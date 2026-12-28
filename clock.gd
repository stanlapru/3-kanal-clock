# Для сборки в Godot Engine (4.2.2):
# 1. Создайте проект с рендером Mobile
# 2. Создайте Node3D
# 3. Подтяните этот скрипт к этой ноде, сохраните сцену
# 4. Добавьте шрифт, музыку в проект, подключите их в Инспекторе справа
# 5. Там же в Инспекторе настройте свойства всем элементам
# 6. Скачайте шаблоны сборки под нужные платформы и генерируйте .exe, .apk, .app и т.д.

extends Node3D

@export_group("Camera")
@export_range(0.0, 60.0, 0.1) var horizontal_orbit_degrees: float = 8.1
@export_range(0.0, 30.0, 0.1) var vertical_orbit_degrees: float = 3.9
@export_range(2.0, 240.0, 0.1) var camera_cycle_seconds: float = 45.8
@export_range(0.0, 360.0, 0.1) var camera_start_phase_degrees: float = 275.6
@export var camera_distance: float = 46.845
@export var use_previous_camera_zoom: bool = false
@export_range(0.0, 180.0, 0.1) var vertical_orbit_phase_degrees: float = 0.0
@export_group("Camera Composition")
@export var keep_clock_inside_guides: bool = true
@export var clock_region_anchor: Vector2 = Vector2(0.53, 0.53)
@export_range(0.0, 60.0, 1.0) var clock_region_margin_at_720p: float = 12.0
@export var enhanced_perspective: bool = true
@export_range(0.55, 1.0, 0.01) var perspective_distance_multiplier: float = 0.82
@export_range(1.0, 4.0, 0.05) var perspective_horizontal_multiplier: float = 1.65
@export_range(1.0, 4.0, 0.05) var perspective_vertical_multiplier: float = 1.65
@export var perspective_adapt_to_aspect: bool = true
@export_range(0.0, 0.30, 0.005) var zoom_limit_easing: float = 0.08
@export_range(1.0, 3.0, 0.05) var geometry_perspective_multiplier: float = 1.5

@export_group("Perspective Limits")
@export var limit_reticle_travel: bool = true
@export var reticle_min_position: Vector2 = Vector2(0.09, 0.1)
@export var reticle_max_position: Vector2 = Vector2(0.825, 0.855)
@export var protect_2d_clock_from_flare: bool = true
@export_range(0.0, 100.0, 1.0) var flare_clock_clearance_at_720p: float = 14.0
@export var show_perspective_limits: bool = false

@export_group("Time Markers")
@export_range(4, 40, 1) var time_marker_count: int = 20
@export_range(0.4, 20.0, 0.05) var time_marker_spacing: float = 5.65
@export_range(-20.0, 60.0, 0.05) var time_marker_front_depth: float = 14.65
@export_range(0.5, 60.0, 0.5) var time_marker_interval_frames: float = 10.0
@export_range(0.65, 1.0, 0.01) var time_marker_rear_scale_falloff: float = 1.0
@export_range(0.0, 2.0, 0.01) var counter_travel_amplitude: float = 0.45
@export_range(1.0, 60.0, 0.1) var counter_travel_seconds: float = 6.9
@export_group("Typography")
@export var clock_font: Font
@export_file("*.ttf") var clock_font_path: String = "res://fonts/channel3.ttf"
@export_range(24, 120, 1) var counter_font_size: int = 56
@export_range(0.25, 0.85, 0.01) var frame_size_ratio: float = 0.47
@export_range(1, 4, 1) var marker_font_resolution: int = 3
@export var use_msdf_marker_font: bool = false
@export var show_ring_labels: bool = true
@export var show_seconds_ring_label: bool = false

@export_group("Ring Depths")
@export_range(-2.0, 2.0, 0.01) var inner_hours_ring_depth: float = 0.34
@export_range(-2.0, 2.0, 0.01) var middle_minutes_ring_depth: float = 0.0
@export_range(-2.0, 2.0, 0.01) var seconds_ring_depth: float = -0.40

@export_group("Spatial Details")
@export var show_spatial_details: bool = true
@export var show_second_connector: bool = false
@export_range(0.05, 4.0, 0.05) var guide_plane_gap: float = 0.55
@export var maintain_spatial_detail_size: bool = true
@export_range(160.0, 230.0, 1.0) var ribbon_extent: float = 200.0
@export_range(0.5, 7.5, 0.05) var guide_indicator_length: float = 2.25
@export_range(0.1, 4.0, 0.05) var guide_timecode_speed: float = 1.95
@export_range(1.0, 4.0, 0.05) var guide_timecode_spacing: float = 1.35
@export_range(1.0, 15.0, 0.05) var guide_cycle_seconds: float = 15.0
@export_range(0.05, 2.0, 0.05) var dot_speed: float = 0.60
@export_range(0.10, 5.0, 0.05) var dot_max_speed: float = 2.40
@export_range(0.1, 10.0, 0.1) var dot_acceleration_seconds: float = 4.80
@export_range(0.1, 8.0, 0.01) var dot_spacing: float = 1.42
@export_range(1, 45, 1) var dots_per_side: int = 18

@export_group("Optical Effects")
@export var show_ring_glow: bool = true
@export_range(0.0, 3.0, 0.01) var ring_glow_intensity: float = 1.0
@export var show_lens_flare: bool = true
@export_range(0.0, 3.0, 0.01) var flare_intensity: float = 0.84
@export_range(0.0, 3.0, 0.01) var halo_intensity: float = 1.07
@export_range(0.0, 3.0, 0.01) var ghost_intensity: float = 3.0
@export_range(0.25, 2.5, 0.01) var flare_size: float = 0.92
@export_range(0.0, 4.0, 0.01) var flare_core_intensity: float = 0.0
@export_range(0.25, 3.0, 0.01) var flare_core_size: float = 1.35
@export_range(0.0, 4.0, 0.01) var flare_streak_intensity: float = 2.15
@export_range(0.25, 4.0, 0.01) var flare_streak_length: float = 1.92
@export_range(0.25, 3.0, 0.01) var flare_streak_width: float = 1.63
@export var show_flare_veil: bool = true
@export_range(0.0, 1.0, 0.01) var flare_veil_intensity: float = 0.83
@export_range(0.01, 0.35, 0.001) var flare_veil_radius: float = 0.115
@export var flare_veil_color: Color = Color("#d0e2f2")

@export_group("Visual Polish")
@export var enable_visual_polish: bool = true
@export_range(0.0, 1.0, 0.01) var ring_glow_definition: float = 0.45
@export_range(0.0, 1.0, 0.01) var flare_core_definition: float = 0.35
@export_range(0.0, 1.0, 0.01) var rear_marker_readability: float = 0.35
@export_enum("Project setting", "At least 2x MSAA", "At least 4x MSAA") var line_msaa_mode: int = 1
@export var avoid_fxaa_blur: bool = true

@export_group("3D Antialiasing")
@export_enum("Previous / Project", "Native + 4x MSAA", "1.5x SSAA + 2x MSAA", "2x SSAA + 2x MSAA", "2x SSAA + 4x MSAA") var antialiasing_quality: int = 3
@export var limit_supersampling_to_4k: bool = true

@export_group("2D Overlay")
@export var show_2d_overlay: bool = true
@export_range(0.65, 0.92, 0.001) var overlay_clock_x: float = 0.82
@export_range(0.60, 0.90, 0.001) var overlay_clock_y: float = 0.78
@export_range(0.06, 0.16, 0.001) var overlay_clock_radius: float = 0.112
@export_range(10.0, 160.0, 1.0) var overlay_timecode_speed: float = 117.0
@export_range(4, 64, 1) var bottom_indicator_segments: int = 20
@export_range(1.0, 30.0, 0.1) var bottom_indicator_pass_seconds: float = 4.5
@export_range(0.0, 10.0, 0.1) var bottom_indicator_pause_seconds: float = 2.0
@export var use_custom_directory_entries: bool = false
@export_range(1, 60, 1) var directory_changes_per_second: int = 15
@export var overlay_directory_entries: PackedStringArray = PackedStringArray()
@export var show_rail_accents: bool = false
@export_range(0.0, 1.0, 0.01) var rail_accent_opacity: float = 0.32

@export_group("Branding")
@export var show_branding: bool = true
@export var station_logo: Texture2D
@export var logo_anchor: Vector2 = Vector2(0.07, 0.075)
@export var logo_max_size_at_720p: Vector2 = Vector2(180.0, 36.0)
@export_range(0.0, 1.0, 0.01) var logo_opacity: float = 0.90
@export var station_caption: String = ""
@export var caption_anchor: Vector2 = Vector2(0.5, 0.91)
@export_range(8, 48, 1) var caption_size_at_720p: int = 20
@export var caption_color: Color = Color("#d5e5e2")
@export_range(0.0, 120.0, 0.5) var caption_repeat_seconds: float = 0.0
@export_range(0.5, 120.0, 0.5) var caption_visible_seconds: float = 8.0

@export_group("Time Source")
@export_enum("System time", "Custom start time (running)", "Fixed preview") var clock_time_mode: int = 0
@export_range(0, 23, 1) var preview_hour: int = 12
@export_range(0, 59, 1) var preview_minute: int = 0
@export_range(0, 59, 1) var preview_second: int = 0
@export_range(0, 59, 1) var preview_frame: int = 0

@export_group("Music")
@export var music_enabled: bool = true
@export var music_stream: AudioStreamMP3
@export_file("*.mp3") var music_path: String = "res://music/3kanal-clock-loop.mp3"
@export_range(-60.0, 0.0, 0.5) var music_volume_db: float = 0.0
@export_range(-250.0, 250.0, 1.0) var music_latency_trim_ms: float = 0.0
@export var music_during_preview: bool = false

@export_group("Standalone")
@export var enable_keyboard_controls: bool = true
@export var start_fullscreen: bool = false
@export var hide_cursor_in_fullscreen: bool = true
@export var enforce_minimum_window_size: bool = false
@export var show_fps_counter: bool = false
@export var unlock_fps: bool = true
@export var force_native_3d_resolution: bool = true

@export_group("Resolution Testing")
@export_enum("Project settings", "1280 x 720", "1920 x 1080", "2560 x 1440", "3840 x 2160") var startup_resolution: int = 0
@export var lock_16_9_output: bool = false
@export_range(0.0, 120.0, 0.5) var benchmark_duration_seconds: float = 0.0
@export_range(1.0, 10.0, 0.5) var benchmark_warmup_seconds: float = 2.5
@export var benchmark_include_capped: bool = true

var _camera: Camera3D
var _clock_assembly: Node3D
var _guide_root: Node3D
var _camera_orbit_radius: float = 46.845
var _base_camera_tangent: float = 0.0
var _marker_bounds: Rect2
var _guide_plane_depth: float = -2.85
var _guide_plane_scale: float = 1.0
var _rear_detail_scale: float = 1.0
var _second_material: ShaderMaterial
var _minutes_material: ShaderMaterial
var _hours_material: ShaderMaterial
var _number_groups: Array[FixedTimeText3D] = []
var _clock_start_ticks: int
var _offset_sample_second: int = -1
var _utc_offset_seconds: float = 0.0
var _ring_shader: Shader
var _ribbon_instance: MeshInstance3D
var _details_instance: MeshInstance3D
var _detail_mesh: ImmediateMesh
var _detail_material: StandardMaterial3D
var _local_frame_index: int = 0
var _local_frame_position: float = 0.0
var _preview_last_mode: int = -1
var _preview_signature := Vector4i(-1, -1, -1, -1)
var _preview_start_usec: int = 0
var _saved_window_mode: Window.Mode = Window.MODE_WINDOWED
var _saved_mouse_mode: Input.MouseMode = Input.MOUSE_MODE_VISIBLE
var _cursor_hidden_by_clock: bool = false
var _time_menu: Control
var _time_menu_input: LineEdit
var _time_menu_error: Label
var _time_menu_previous_mouse_mode: Input.MouseMode = Input.MOUSE_MODE_VISIBLE
var _marker_font: Font
var _last_marker_frame: int = -1
var _last_marker_interval: float = -1.0
var _cached_timecode: String = "00:00:00:00"
var _last_timecode_frame: int = -1
var _guide_texture_visible: bool = false
var _last_glow_intensity: float = -1.0
var _polish_initialized: bool = false
var _original_msaa: Viewport.MSAA = Viewport.MSAA_DISABLED
var _original_screen_space_aa: Viewport.ScreenSpaceAA = Viewport.SCREEN_SPACE_AA_DISABLED
var _original_scaling_3d_mode: Viewport.Scaling3DMode = Viewport.SCALING_3D_MODE_BILINEAR
var _original_scaling_3d_scale: float = 1.0
var _native_resolution_override: bool = false
var _last_ring_definition: float = -1.0
var _last_flare_definition: float = -1.0
var _last_rear_readability: float = -1.0
var _fps_mode_initialized: bool = false
var _fps_mode_applied: bool = false
var _saved_vsync_mode: DisplayServer.VSyncMode = DisplayServer.VSYNC_ENABLED
var _music_player: AudioStreamPlayer
var _music_duration: float = 0.0
var _music_base_rate: float = 1.0
var _music_next_check_usec: int = 0
var _music_audio_latency: float = 0.0
var _music_filtered_error: float = 0.0
var _music_error_seconds: float = 0.0
var _music_has_error: bool = false
var _music_status: String = "OFF"
var _benchmark_active: bool = false
var _benchmark_cases: Array[Dictionary] = []
var _benchmark_results: Array[Dictionary] = []
var _benchmark_saved: Dictionary = {}
var _benchmark_index: int = -1
var _benchmark_samples := PackedFloat64Array()
var _benchmark_sum_ms: float = 0.0
var _benchmark_duration: float = 0.0
var _benchmark_warmup_until: int = 0
var _benchmark_sample_start: int = 0
var _benchmark_last_frame: int = 0
var _benchmark_next_hud: int = 0
var _benchmark_focus_lost: bool = false
var _benchmark_status: String = ""
var _ring_glow_shader: Shader
var _minutes_glow: ShaderMaterial
var _hours_glow: ShaderMaterial
var _seconds_glow: ShaderMaterial
var _glow_materials: Array[ShaderMaterial] = []
var _flare_rect: ColorRect
var _flare_material: ShaderMaterial
var _flare_veil_rect: ColorRect
var _flare_veil_material: ShaderMaterial
var _composition_font_height: float = 0.0
var _composition_font_size: int = -1
var _composition_text_width: float = 0.0
var _flare_safe_center: Vector2 = Vector2.ZERO
var _flare_safe_distance: float = 0.0
var _endpoint_groups: Array[FixedTimeText3D] = []
var _guide_scrolling_labels: Array[Sprite3D] = []
var _guide_text_canvas: GuideTextCanvas
var _guide_text_viewport: SubViewport
var _indicator_mesh: ImmediateMesh
var _indicator_instance: MeshInstance3D
var _indicator_material: StandardMaterial3D
var _overlay: BroadcastOverlay
var _directory_overlay: DirectoryListingOverlay
var _directory_schedule := PackedInt32Array()

var hours: int = 0
var minutes: int = 0
var seconds: int = 0
var frames: int = 0
var second_phase: float = 0.0
var minutes_phase: float = 0.0
var hours_phase: float = 0.0

const SEGMENTS: int = 256
const CONNECTOR_STEPS: int = 30
const CENTER_COUNTER_INDEX: int = 3
const REFERENCE_MARKER_COUNT: int = 10
const REFERENCE_MARKER_SPACING: float = 5.25
const REFERENCE_MARKER_FRONT_DEPTH: float = 13.95
const REFERENCE_MARKER_FALLOFF: float = 0.84
const HOURS_RADIUS: float = 2.0675
const MINUTES_RADIUS: float = 2.43
const SECONDS_RADIUS: float = 2.78
const HOURS_WIDTH: float = 0.270
const MINUTES_WIDTH: float = 0.082
const SECONDS_WIDTH: float = 0.018
const GUIDE_Y: float = -0.04
const REFERENCE_GUIDE_DEPTH: float = -0.82
const REFERENCE_REAR_DEPTH: float = -33.30
const GUIDE_SEPARATION: float = 0.40
const GUIDE_INNER_EDGE: float = 0.55
const MIN_RIBBON_EXTENT: float = 160.0
const GUIDE_TIMECODE_COUNT: int = 64
const RETICLE_HALF_SIZE: float = 0.30
const CLOCK_FPS: int = 60
const DIRECTORY_SQUARE_START_FRAME: int = 4 * CLOCK_FPS
const DIRECTORY_TEXT_START_FRAME: int = 9 * CLOCK_FPS + 45
# Авторские имена каталогов по тематике телепрограмм.
const DIRECTORY_PATHS: Array[String] = [
	"РЕГИОН",
	"РЕГИОН/ПОДМОСКОВЬЕ",
	"РЕГИОН/ПОДМОСКОВЬЕ (2)",
	"РЕГИОН/ПОДМОСКОВЬЕ (3)",
	"РЕГИОН/ПОДМОСКОВЬЕ/РАЙОНЫ",
	"РЕГИОН/ПОДМОСКОВЬЕ/ГОРОДА",
	"РЕГИОН/ПОДМОСКОВЬЕ/ПОСЕЛЕНИЯ",
	"РЕГИОН/ПОДМОСКОВЬЕ/ОБЛАСТНЫЕ НОВОСТИ",
	"РЕГИОН/СОБЫТИЯ",
	"РЕГИОН/СОБЫТИЯ (2)",
	"РЕГИОН/СОБЫТИЯ/ХРОНИКА ДНЯ",
	"РЕГИОН/СОБЫТИЯ/КОРРЕСПОНДЕНТЫ",
	"РЕГИОН/СОБЫТИЯ/ВЫЕЗДНАЯ СЪЁМКА",
	"РЕГИОН/СОБЫТИЯ/С МЕСТА",
	"РЕГИОН/СОБЫТИЯ (3)",
	"РЕГИОН/МУНИЦИПАЛИТЕТЫ",
	"РЕГИОН/МУНИЦИПАЛИТЕТЫ (2)",
	"РЕГИОН/МУНИЦИПАЛИТЕТЫ (3)",
	"РЕГИОН/МУНИЦИПАЛИТЕТЫ/АДМИНИСТРАЦИЯ",
	"РЕГИОН/МУНИЦИПАЛИТЕТЫ/БЮДЖЕТ",
	"РЕГИОН/МУНИЦИПАЛИТЕТЫ/СОВЕТ ДЕПУТАТОВ",
	"РЕГИОН/МУНИЦИПАЛИТЕТЫ/БЛАГОУСТРОЙСТВО",
	"РЕГИОН/ЖКХ",
	"РЕГИОН/ЖКХ (2)",
	"РЕГИОН/ЖКХ (3)",
	"РЕГИОН/ЖКХ/ТЕПЛОСНАБЖЕНИЕ",
	"РЕГИОН/ЖКХ/ВОДОСНАБЖЕНИЕ",
	"РЕГИОН/ЖКХ/РЕМОНТ",
	"РЕГИОН/ЖКХ/ДВОРЫ",
	"РЕГИОН/ТРАНСПОРТ",
	"РЕГИОН/ТРАНСПОРТ (2)",
	"РЕГИОН/ТРАНСПОРТ/ЭЛЕКТРИЧКИ",
	"РЕГИОН/ТРАНСПОРТ/СТАНЦИИ",
	"РЕГИОН/ТРАНСПОРТ/АВТОБУСЫ",
	"РЕГИОН/ТРАНСПОРТ/ШОССЕ",
	"РЕГИОН/ТРАНСПОРТ (3)",
	"РЕГИОН/СОЦИАЛЬНАЯ СФЕРА",
	"РЕГИОН/СОЦИАЛЬНАЯ СФЕРА (2)",
	"РЕГИОН/СОЦИАЛЬНАЯ СФЕРА (3)",
	"РЕГИОН/СОЦИАЛЬНАЯ СФЕРА/ШКОЛЫ",
	"РЕГИОН/СОЦИАЛЬНАЯ СФЕРА/ПОЛИКЛИНИКИ",
	"РЕГИОН/СОЦИАЛЬНАЯ СФЕРА/ЛЬГОТЫ",
	"РЕГИОН/СОЦИАЛЬНАЯ СФЕРА/ЗАНЯТОСТЬ",
	"РЕГИОН/КУЛЬТУРА",
	"РЕГИОН/КУЛЬТУРА (2)",
	"РЕГИОН/КУЛЬТУРА (3)",
	"РЕГИОН/КУЛЬТУРА/МУЗЕИ",
	"РЕГИОН/КУЛЬТУРА/УСАДЬБЫ",
	"РЕГИОН/КУЛЬТУРА/ВЫСТАВКИ",
	"РЕГИОН/КУЛЬТУРА/РЕМЁСЛА",
	"РЕГИОН/ХОЗЯЙСТВО",
	"РЕГИОН/ХОЗЯЙСТВО (2)",
	"РЕГИОН/ХОЗЯЙСТВО/ФЕРМЕРЫ",
	"РЕГИОН/ХОЗЯЙСТВО/УРОЖАЙ",
	"РЕГИОН/ХОЗЯЙСТВО/ПРЕДПРИЯТИЯ",
	"РЕГИОН/ХОЗЯЙСТВО/ПРОМЫСЛЫ",
	"РЕГИОН/ХОЗЯЙСТВО (3)",
	"РЕГИОН (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ",
	"БОЛЬШОЕ ПЛАВАНИЕ/СТУДИЯ",
	"БОЛЬШОЕ ПЛАВАНИЕ/СТУДИЯ (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/СТУДИЯ (3)",
	"БОЛЬШОЕ ПЛАВАНИЕ/СТУДИЯ/ВЕДУЩИЕ",
	"БОЛЬШОЕ ПЛАВАНИЕ/СТУДИЯ/ГОСТИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/СТУДИЯ/БЕСЕДА",
	"БОЛЬШОЕ ПЛАВАНИЕ/СТУДИЯ/ПРЯМОЙ ЭФИР",
	"БОЛЬШОЕ ПЛАВАНИЕ/МУЗЫКА",
	"БОЛЬШОЕ ПЛАВАНИЕ/МУЗЫКА (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/МУЗЫКА/КОНЦЕРТЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/МУЗЫКА/ПЕСНИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/МУЗЫКА/ИСПОЛНИТЕЛИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/МУЗЫКА/АЛЬБОМЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/МУЗЫКА (3)",
	"БОЛЬШОЕ ПЛАВАНИЕ/КИНО",
	"БОЛЬШОЕ ПЛАВАНИЕ/КИНО (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/КИНО (3)",
	"БОЛЬШОЕ ПЛАВАНИЕ/КИНО/ПРЕМЬЕРЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/КИНО/АКТЁРЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/КИНО/СЪЁМКИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/КИНО/ФЕСТИВАЛИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ТЕЛЕВИДЕНИЕ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ТЕЛЕВИДЕНИЕ (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ТЕЛЕВИДЕНИЕ (3)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ТЕЛЕВИДЕНИЕ/ЗАКУЛИСЬЕ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ТЕЛЕВИДЕНИЕ/ИНТЕРВЬЮ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ТЕЛЕВИДЕНИЕ/ПЕРЕДАЧИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ТЕЛЕВИДЕНИЕ/АНОНСЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ЛЮДИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ЛЮДИ (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ЛЮДИ/СЕМЬЯ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ЛЮДИ/БИОГРАФИЯ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ЛЮДИ/ПРОФЕССИЯ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ЛЮДИ/ИСТОРИИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ЛЮДИ (3)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДОСУГ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДОСУГ (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДОСУГ (3)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДОСУГ/ТЕАТРЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДОСУГ/КНИГИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДОСУГ/УВЛЕЧЕНИЯ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДОСУГ/ВЫСТАВКИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДНЕВНОЙ ЭФИР",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДНЕВНОЙ ЭФИР (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДНЕВНОЙ ЭФИР (3)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДНЕВНОЙ ЭФИР/ТЕМА ДНЯ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДНЕВНОЙ ЭФИР/КУЛЬТУРНЫЙ ОБЗОР",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДНЕВНОЙ ЭФИР/ВИДЕОСЮЖЕТЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ДНЕВНОЙ ЭФИР/ПОДБОРКА",
	"БОЛЬШОЕ ПЛАВАНИЕ/ИСКУССТВО",
	"БОЛЬШОЕ ПЛАВАНИЕ/ИСКУССТВО (2)",
	"БОЛЬШОЕ ПЛАВАНИЕ/ИСКУССТВО/СЦЕНА",
	"БОЛЬШОЕ ПЛАВАНИЕ/ИСКУССТВО/ПОСТАНОВКИ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ИСКУССТВО/ФОТОГРАФИЯ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ИСКУССТВО/КОМПОЗИТОРЫ",
	"БОЛЬШОЕ ПЛАВАНИЕ/ИСКУССТВО (3)",
	"ЦЕНА ВОПРОСА",
	"ЦЕНА ВОПРОСА/БИЗНЕС",
	"ЦЕНА ВОПРОСА/БИЗНЕС (2)",
	"ЦЕНА ВОПРОСА/БИЗНЕС (3)",
	"ЦЕНА ВОПРОСА/БИЗНЕС/ПРЕДПРИНИМАТЕЛИ",
	"ЦЕНА ВОПРОСА/БИЗНЕС/СДЕЛКИ",
	"ЦЕНА ВОПРОСА/БИЗНЕС/ПАРТНЁРСТВО",
	"ЦЕНА ВОПРОСА/БИЗНЕС/КОНКУРЕНЦИЯ",
	"ЦЕНА ВОПРОСА/ФИНАНСЫ",
	"ЦЕНА ВОПРОСА/ФИНАНСЫ (2)",
	"ЦЕНА ВОПРОСА/ФИНАНСЫ/КАПИТАЛ",
	"ЦЕНА ВОПРОСА/ФИНАНСЫ/ВКЛАДЫ",
	"ЦЕНА ВОПРОСА/ФИНАНСЫ/КРЕДИТЫ",
	"ЦЕНА ВОПРОСА/ФИНАНСЫ/ДОХОДЫ",
	"ЦЕНА ВОПРОСА/ФИНАНСЫ (3)",
	"ЦЕНА ВОПРОСА/НЕДВИЖИМОСТЬ",
	"ЦЕНА ВОПРОСА/НЕДВИЖИМОСТЬ (2)",
	"ЦЕНА ВОПРОСА/НЕДВИЖИМОСТЬ (3)",
	"ЦЕНА ВОПРОСА/НЕДВИЖИМОСТЬ/КВАРТИРЫ",
	"ЦЕНА ВОПРОСА/НЕДВИЖИМОСТЬ/ЗАГОРОДНЫЙ ДОМ",
	"ЦЕНА ВОПРОСА/НЕДВИЖИМОСТЬ/АРХИТЕКТУРА",
	"ЦЕНА ВОПРОСА/НЕДВИЖИМОСТЬ/ИНТЕРЬЕР",
	"ЦЕНА ВОПРОСА/АВТОМОБИЛИ",
	"ЦЕНА ВОПРОСА/АВТОМОБИЛИ (2)",
	"ЦЕНА ВОПРОСА/АВТОМОБИЛИ (3)",
	"ЦЕНА ВОПРОСА/АВТОМОБИЛИ/АВТОСАЛОН",
	"ЦЕНА ВОПРОСА/АВТОМОБИЛИ/ТЕСТ-ДРАЙВ",
	"ЦЕНА ВОПРОСА/АВТОМОБИЛИ/КОМПЛЕКТАЦИЯ",
	"ЦЕНА ВОПРОСА/АВТОМОБИЛИ/СЕРВИС",
	"ЦЕНА ВОПРОСА/РЫНОК",
	"ЦЕНА ВОПРОСА/РЫНОК (2)",
	"ЦЕНА ВОПРОСА/РЫНОК/ЦЕНЫ",
	"ЦЕНА ВОПРОСА/РЫНОК/УСЛУГИ",
	"ЦЕНА ВОПРОСА/РЫНОК/СПРОС",
	"ЦЕНА ВОПРОСА/РЫНОК/ПРЕДЛОЖЕНИЕ",
	"ЦЕНА ВОПРОСА/РЫНОК (3)",
	"ЦЕНА ВОПРОСА/СТИЛЬ ЖИЗНИ",
	"ЦЕНА ВОПРОСА/СТИЛЬ ЖИЗНИ (2)",
	"ЦЕНА ВОПРОСА/СТИЛЬ ЖИЗНИ (3)",
	"ЦЕНА ВОПРОСА/СТИЛЬ ЖИЗНИ/ПУТЕШЕСТВИЯ",
	"ЦЕНА ВОПРОСА/СТИЛЬ ЖИЗНИ/ЯХТЫ",
	"ЦЕНА ВОПРОСА/СТИЛЬ ЖИЗНИ/МОДА",
	"ЦЕНА ВОПРОСА/СТИЛЬ ЖИЗНИ/РЕСТОРАНЫ",
	"ЦЕНА ВОПРОСА/ПОКУПКИ",
	"ЦЕНА ВОПРОСА/ПОКУПКИ (2)",
	"ЦЕНА ВОПРОСА/ПОКУПКИ (3)",
	"ЦЕНА ВОПРОСА/ПОКУПКИ/ВЫБОР ТОВАРА",
	"ЦЕНА ВОПРОСА/ПОКУПКИ/КАЧЕСТВО",
	"ЦЕНА ВОПРОСА/ПОКУПКИ/ГАРАНТИИ",
	"ЦЕНА ВОПРОСА/ПОКУПКИ/СОПОСТАВЛЕНИЕ ЦЕН",
	"ЦЕНА ВОПРОСА/СТУДИЯ",
	"ЦЕНА ВОПРОСА/СТУДИЯ (2)",
	"ЦЕНА ВОПРОСА/СТУДИЯ/ЭКСПЕРТЫ",
	"ЦЕНА ВОПРОСА/СТУДИЯ/ГОСТИ",
	"ЦЕНА ВОПРОСА/СТУДИЯ/ПЕРЕГОВОРЫ",
	"ЦЕНА ВОПРОСА/СТУДИЯ/ВОПРОСЫ ВЕДУЩИХ",
	"ЦЕНА ВОПРОСА/СТУДИЯ (3)",
	"ВЫВОДЫ",
	"ВЫВОДЫ/ИТОГИ НЕДЕЛИ",
	"ВЫВОДЫ/ИТОГИ НЕДЕЛИ (2)",
	"ВЫВОДЫ/ИТОГИ НЕДЕЛИ (3)",
	"ВЫВОДЫ/ИТОГИ НЕДЕЛИ/ОБЗОР",
	"ВЫВОДЫ/ИТОГИ НЕДЕЛИ/СОБЫТИЯ",
	"ВЫВОДЫ/ИТОГИ НЕДЕЛИ/ХРОНИКА",
	"ВЫВОДЫ/ИТОГИ НЕДЕЛИ/ПОДВЕДЕНИЕ ИТОГОВ",
	"ВЫВОДЫ/ПОЛИТИКА",
	"ВЫВОДЫ/ПОЛИТИКА (2)",
	"ВЫВОДЫ/ПОЛИТИКА/ПАРЛАМЕНТ",
	"ВЫВОДЫ/ПОЛИТИКА/ГОСУДАРСТВЕННЫЕ РЕШЕНИЯ",
	"ВЫВОДЫ/ПОЛИТИКА/ВЫБОРЫ",
	"ВЫВОДЫ/ПОЛИТИКА/ПАРТИИ",
	"ВЫВОДЫ/ПОЛИТИКА (3)",
	"ВЫВОДЫ/ЭКОНОМИКА",
	"ВЫВОДЫ/ЭКОНОМИКА (2)",
	"ВЫВОДЫ/ЭКОНОМИКА (3)",
	"ВЫВОДЫ/ЭКОНОМИКА/БЮДЖЕТ",
	"ВЫВОДЫ/ЭКОНОМИКА/ПРОМЫШЛЕННОСТЬ",
	"ВЫВОДЫ/ЭКОНОМИКА/ТОРГОВЛЯ",
	"ВЫВОДЫ/ЭКОНОМИКА/РЕФОРМЫ",
	"ВЫВОДЫ/ОБЩЕСТВО",
	"ВЫВОДЫ/ОБЩЕСТВО (2)",
	"ВЫВОДЫ/ОБЩЕСТВО (3)",
	"ВЫВОДЫ/ОБЩЕСТВО/ОБРАЗОВАНИЕ",
	"ВЫВОДЫ/ОБЩЕСТВО/ЗДРАВООХРАНЕНИЕ",
	"ВЫВОДЫ/ОБЩЕСТВО/СОЦИАЛЬНАЯ ПОЛИТИКА",
	"ВЫВОДЫ/ОБЩЕСТВО/ОБЩЕСТВЕННОЕ МНЕНИЕ",
	"ВЫВОДЫ/МИРОВЫЕ СОБЫТИЯ",
	"ВЫВОДЫ/МИРОВЫЕ СОБЫТИЯ (2)",
	"ВЫВОДЫ/МИРОВЫЕ СОБЫТИЯ/ДИПЛОМАТИЯ",
	"ВЫВОДЫ/МИРОВЫЕ СОБЫТИЯ/МЕЖДУНАРОДНЫЕ СВЯЗИ",
	"ВЫВОДЫ/МИРОВЫЕ СОБЫТИЯ/ПЕРЕГОВОРЫ",
	"ВЫВОДЫ/МИРОВЫЕ СОБЫТИЯ/ОБЗОР ПРЕССЫ",
	"ВЫВОДЫ/МИРОВЫЕ СОБЫТИЯ (3)",
	"ВЫВОДЫ/АНАЛИТИКА",
	"ВЫВОДЫ/АНАЛИТИКА (2)",
	"ВЫВОДЫ/АНАЛИТИКА (3)",
	"ВЫВОДЫ/АНАЛИТИКА/ПРИЧИНЫ",
	"ВЫВОДЫ/АНАЛИТИКА/ПОСЛЕДСТВИЯ",
	"ВЫВОДЫ/АНАЛИТИКА/ДАННЫЕ",
	"ВЫВОДЫ/АНАЛИТИКА/ПРОГНОЗ",
	"ВЫВОДЫ/КОРРЕСПОНДЕНТЫ",
	"ВЫВОДЫ/КОРРЕСПОНДЕНТЫ (2)",
	"ВЫВОДЫ/КОРРЕСПОНДЕНТЫ (3)",
	"ВЫВОДЫ/КОРРЕСПОНДЕНТЫ/РЕПОРТАЖИ",
	"ВЫВОДЫ/КОРРЕСПОНДЕНТЫ/СВОДКА",
	"ВЫВОДЫ/КОРРЕСПОНДЕНТЫ/ИНТЕРВЬЮ",
	"ВЫВОДЫ/КОРРЕСПОНДЕНТЫ/ВКЛЮЧЕНИЕ",
	"ВЫВОДЫ/КОММЕНТАРИЙ",
	"ВЫВОДЫ/КОММЕНТАРИЙ (2)",
	"ВЫВОДЫ/КОММЕНТАРИЙ/МНЕНИЯ",
	"ВЫВОДЫ/КОММЕНТАРИЙ/АРГУМЕНТЫ",
	"ВЫВОДЫ/КОММЕНТАРИЙ/ЭКСПЕРТЫ",
	"ВЫВОДЫ/КОММЕНТАРИЙ/ВЫВОДЫ АВТОРА",
	"ВЫВОДЫ/КОММЕНТАРИЙ (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕГИОНЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕГИОНЫ (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕГИОНЫ (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕГИОНЫ/ПРОВИНЦИЯ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕГИОНЫ/МАЛЫЕ ГОРОДА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕГИОНЫ/СЁЛА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕГИОНЫ/ОБЛАСТНЫЕ ЦЕНТРЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ЛЮДИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ЛЮДИ (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ЛЮДИ/ГЕРОИ СЮЖЕТА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ЛЮДИ/СЕМЬИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ЛЮДИ/ПРОФЕССИИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ЛЮДИ/ПОКОЛЕНИЯ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ЛЮДИ (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ИНФРАСТРУКТУРА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ИНФРАСТРУКТУРА (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ИНФРАСТРУКТУРА (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ИНФРАСТРУКТУРА/ДОРОГИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ИНФРАСТРУКТУРА/МОСТЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ИНФРАСТРУКТУРА/СТРОИТЕЛЬСТВО",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ИНФРАСТРУКТУРА/СВЯЗЬ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ПРОИЗВОДСТВО",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ПРОИЗВОДСТВО (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ПРОИЗВОДСТВО (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ПРОИЗВОДСТВО/ЗАВОДЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ПРОИЗВОДСТВО/МАСТЕРСКИЕ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ПРОИЗВОДСТВО/ТЕХНОЛОГИИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ПРОИЗВОДСТВО/РАБОЧИЕ МЕСТА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/КУЛЬТУРА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/КУЛЬТУРА (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/КУЛЬТУРА/ПАМЯТНИКИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/КУЛЬТУРА/ХУДОЖНИКИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/КУЛЬТУРА/ТРАДИЦИИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/КУЛЬТУРА/МУЗЫКАНТЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/КУЛЬТУРА (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ГОРОДСКАЯ СРЕДА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ГОРОДСКАЯ СРЕДА (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ГОРОДСКАЯ СРЕДА (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ГОРОДСКАЯ СРЕДА/ЖИЛЫЕ КВАРТАЛЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ГОРОДСКАЯ СРЕДА/УЛИЦЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ГОРОДСКАЯ СРЕДА/ПАРКИ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/ГОРОДСКАЯ СРЕДА/СТАРЫЙ ФОНД",
	"СТРАНА. СПЕЦРЕПОРТАЖ/СЪЁМОЧНАЯ ГРУППА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/СЪЁМОЧНАЯ ГРУППА (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/СЪЁМОЧНАЯ ГРУППА (3)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/СЪЁМОЧНАЯ ГРУППА/ЭКСПЕДИЦИЯ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/СЪЁМОЧНАЯ ГРУППА/МАРШРУТ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/СЪЁМОЧНАЯ ГРУППА/НАТУРА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/СЪЁМОЧНАЯ ГРУППА/ИНТЕРВЬЮ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕПОРТАЖ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕПОРТАЖ (2)",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕПОРТАЖ/СВИДЕТЕЛЬСТВА",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕПОРТАЖ/ДОКУМЕНТЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕПОРТАЖ/СИНХРОНЫ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕПОРТАЖ/МОНТАЖ",
	"СТРАНА. СПЕЦРЕПОРТАЖ/РЕПОРТАЖ (3)",
	"ГЛАВНАЯ ТЕМА",
	"ГЛАВНАЯ ТЕМА/ПОВЕСТКА",
	"ГЛАВНАЯ ТЕМА/ПОВЕСТКА (2)",
	"ГЛАВНАЯ ТЕМА/ПОВЕСТКА (3)",
	"ГЛАВНАЯ ТЕМА/ПОВЕСТКА/ТЕМА ДНЯ",
	"ГЛАВНАЯ ТЕМА/ПОВЕСТКА/ГЛАВНОЕ СОБЫТИЕ",
	"ГЛАВНАЯ ТЕМА/ПОВЕСТКА/ОБЗОР ДНЯ",
	"ГЛАВНАЯ ТЕМА/ПОВЕСТКА/ПРЕССА",
	"ГЛАВНАЯ ТЕМА/ГОСУДАРСТВО",
	"ГЛАВНАЯ ТЕМА/ГОСУДАРСТВО (2)",
	"ГЛАВНАЯ ТЕМА/ГОСУДАРСТВО/ЗАКОНОДАТЕЛЬСТВО",
	"ГЛАВНАЯ ТЕМА/ГОСУДАРСТВО/ПРАВИТЕЛЬСТВО",
	"ГЛАВНАЯ ТЕМА/ГОСУДАРСТВО/ПАРЛАМЕНТ",
	"ГЛАВНАЯ ТЕМА/ГОСУДАРСТВО/ПРОГРАММЫ РАЗВИТИЯ",
	"ГЛАВНАЯ ТЕМА/ГОСУДАРСТВО (3)",
	"ГЛАВНАЯ ТЕМА/ВНУТРЕННЯЯ ПОЛИТИКА",
	"ГЛАВНАЯ ТЕМА/ВНУТРЕННЯЯ ПОЛИТИКА (2)",
	"ГЛАВНАЯ ТЕМА/ВНУТРЕННЯЯ ПОЛИТИКА (3)",
	"ГЛАВНАЯ ТЕМА/ВНУТРЕННЯЯ ПОЛИТИКА/РЕГИОНЫ",
	"ГЛАВНАЯ ТЕМА/ВНУТРЕННЯЯ ПОЛИТИКА/ИНИЦИАТИВЫ",
	"ГЛАВНАЯ ТЕМА/ВНУТРЕННЯЯ ПОЛИТИКА/ПАРТИИ",
	"ГЛАВНАЯ ТЕМА/ВНУТРЕННЯЯ ПОЛИТИКА/ДЕБАТЫ",
	"ГЛАВНАЯ ТЕМА/ВНЕШНЯЯ ПОЛИТИКА",
	"ГЛАВНАЯ ТЕМА/ВНЕШНЯЯ ПОЛИТИКА (2)",
	"ГЛАВНАЯ ТЕМА/ВНЕШНЯЯ ПОЛИТИКА (3)",
	"ГЛАВНАЯ ТЕМА/ВНЕШНЯЯ ПОЛИТИКА/ДИПЛОМАТИЯ",
	"ГЛАВНАЯ ТЕМА/ВНЕШНЯЯ ПОЛИТИКА/СОГЛАШЕНИЯ",
	"ГЛАВНАЯ ТЕМА/ВНЕШНЯЯ ПОЛИТИКА/ВСТРЕЧИ",
	"ГЛАВНАЯ ТЕМА/ВНЕШНЯЯ ПОЛИТИКА/МЕЖДУНАРОДНЫЙ ОБЗОР",
	"ГЛАВНАЯ ТЕМА/ЭКОНОМИКА",
	"ГЛАВНАЯ ТЕМА/ЭКОНОМИКА (2)",
	"ГЛАВНАЯ ТЕМА/ЭКОНОМИКА/ИНФЛЯЦИЯ",
	"ГЛАВНАЯ ТЕМА/ЭКОНОМИКА/ПРОИЗВОДСТВО",
	"ГЛАВНАЯ ТЕМА/ЭКОНОМИКА/РЫНОК ТРУДА",
	"ГЛАВНАЯ ТЕМА/ЭКОНОМИКА/ТАРИФЫ",
	"ГЛАВНАЯ ТЕМА/ЭКОНОМИКА (3)",
	"ГЛАВНАЯ ТЕМА/ОБЩЕСТВО",
	"ГЛАВНАЯ ТЕМА/ОБЩЕСТВО (2)",
	"ГЛАВНАЯ ТЕМА/ОБЩЕСТВО (3)",
	"ГЛАВНАЯ ТЕМА/ОБЩЕСТВО/СЕМЕЙНАЯ ПОЛИТИКА",
	"ГЛАВНАЯ ТЕМА/ОБЩЕСТВО/ОБРАЗОВАНИЕ",
	"ГЛАВНАЯ ТЕМА/ОБЩЕСТВО/МЕДИЦИНА",
	"ГЛАВНАЯ ТЕМА/ОБЩЕСТВО/КУЛЬТУРА",
	"ГЛАВНАЯ ТЕМА/КОММЕНТАРИЙ",
	"ГЛАВНАЯ ТЕМА/КОММЕНТАРИЙ (2)",
	"ГЛАВНАЯ ТЕМА/КОММЕНТАРИЙ (3)",
	"ГЛАВНАЯ ТЕМА/КОММЕНТАРИЙ/ПОЗИЦИЯ",
	"ГЛАВНАЯ ТЕМА/КОММЕНТАРИЙ/ЭКСПЕРТИЗА",
	"ГЛАВНАЯ ТЕМА/КОММЕНТАРИЙ/ВОПРОСЫ",
	"ГЛАВНАЯ ТЕМА/КОММЕНТАРИЙ/АРГУМЕНТЫ",
	"ГЛАВНАЯ ТЕМА/СОБЫТИЯ",
	"ГЛАВНАЯ ТЕМА/СОБЫТИЯ (2)",
	"ГЛАВНАЯ ТЕМА/СОБЫТИЯ/ХРОНОЛОГИЯ",
	"ГЛАВНАЯ ТЕМА/СОБЫТИЯ/КОРРЕСПОНДЕНТ",
	"ГЛАВНАЯ ТЕМА/СОБЫТИЯ/ВИДЕОРЯД",
	"ГЛАВНАЯ ТЕМА/СОБЫТИЯ/ЗАЯВЛЕНИЯ",
	"ГЛАВНАЯ ТЕМА/СОБЫТИЯ (3)",
	"ГОРОД",
	"ГОРОД/НОВОСТИ",
	"ГОРОД/НОВОСТИ (2)",
	"ГОРОД/НОВОСТИ (3)",
	"ГОРОД/НОВОСТИ/МОСКВА",
	"ГОРОД/НОВОСТИ/ХРОНИКА",
	"ГОРОД/НОВОСТИ/ВЫПУСК ДНЯ",
	"ГОРОД/НОВОСТИ/СОБЫТИЯ",
	"ГОРОД/РЕПОРТАЖ",
	"ГОРОД/РЕПОРТАЖ (2)",
	"ГОРОД/РЕПОРТАЖ/УЛИЦЫ",
	"ГОРОД/РЕПОРТАЖ/ЖИТЕЛИ",
	"ГОРОД/РЕПОРТАЖ/ГОРОДСКИЕ ИСТОРИИ",
	"ГОРОД/РЕПОРТАЖ/СПЕЦКОР",
	"ГОРОД/РЕПОРТАЖ (3)",
	"ГОРОД/ТРАНСПОРТ",
	"ГОРОД/ТРАНСПОРТ (2)",
	"ГОРОД/ТРАНСПОРТ (3)",
	"ГОРОД/ТРАНСПОРТ/МЕТРО",
	"ГОРОД/ТРАНСПОРТ/ТРАМВАИ",
	"ГОРОД/ТРАНСПОРТ/АВТОБУСЫ",
	"ГОРОД/ТРАНСПОРТ/ДОРОЖНАЯ СЕТЬ",
	"ГОРОД/ЖКХ",
	"ГОРОД/ЖКХ (2)",
	"ГОРОД/ЖКХ (3)",
	"ГОРОД/ЖКХ/ДВОРЫ",
	"ГОРОД/ЖКХ/КРЫШИ",
	"ГОРОД/ЖКХ/ОТОПЛЕНИЕ",
	"ГОРОД/ЖКХ/КОММУНАЛЬНЫЕ СЛУЖБЫ",
	"ГОРОД/ДЕНЬГИ",
	"ГОРОД/ДЕНЬГИ (2)",
	"ГОРОД/ДЕНЬГИ/ГОРОДСКОЙ БЮДЖЕТ",
	"ГОРОД/ДЕНЬГИ/РОЗНИЦА",
	"ГОРОД/ДЕНЬГИ/ТАРИФЫ",
	"ГОРОД/ДЕНЬГИ/РЫНОК ЖИЛЬЯ",
	"ГОРОД/ДЕНЬГИ (3)",
	"ГОРОД/ЗДОРОВЬЕ",
	"ГОРОД/ЗДОРОВЬЕ (2)",
	"ГОРОД/ЗДОРОВЬЕ (3)",
	"ГОРОД/ЗДОРОВЬЕ/БОЛЬНИЦЫ",
	"ГОРОД/ЗДОРОВЬЕ/ПОЛИКЛИНИКИ",
	"ГОРОД/ЗДОРОВЬЕ/ПРОФИЛАКТИКА",
	"ГОРОД/ЗДОРОВЬЕ/СКОРАЯ ПОМОЩЬ",
	"ГОРОД/КУЛЬТУРА",
	"ГОРОД/КУЛЬТУРА (2)",
	"ГОРОД/КУЛЬТУРА (3)",
	"ГОРОД/КУЛЬТУРА/ТЕАТРЫ",
	"ГОРОД/КУЛЬТУРА/МУЗЕИ",
	"ГОРОД/КУЛЬТУРА/АФИША",
	"ГОРОД/КУЛЬТУРА/ВЫСТАВКИ",
	"ГОРОД/РАЙОНЫ",
	"ГОРОД/РАЙОНЫ (2)",
	"ГОРОД/РАЙОНЫ/ОКРУГА",
	"ГОРОД/РАЙОНЫ/СТАРАЯ МОСКВА",
	"ГОРОД/РАЙОНЫ/НОВОСТРОЙКИ",
	"ГОРОД/РАЙОНЫ/БЛАГОУСТРОЙСТВО",
	"ГОРОД/РАЙОНЫ (3)",
]
const DIRECTORY_HOLD_FRAMES: Array[int] = [
	80, 3, 7, 6, 10, 6, 3, 7, 1, 6, 7, 6, 22, 5, 8, 5, 5, 7, 4, 5,
	2, 8, 1, 5, 8, 9, 1, 5, 8, 5, 1, 9, 1, 3, 4, 5, 5, 5, 5, 38,
	7, 1, 7, 3, 5, 1, 10, 4, 5, 6, 1, 1, 1, 2, 13, 1, 9, 1, 5, 7,
	9, 2, 19, 4, 4, 7, 4, 11, 2, 7, 10, 1, 5, 2, 4, 2, 4, 1, 120, 2,
	9, 4, 1, 3, 6, 12, 1, 13, 1, 2, 4, 8, 4, 1, 4, 7, 2, 11, 6, 40,
	1, 7, 4, 2, 9, 6, 2, 8, 4, 1, 1, 5, 6, 2, 2, 8, 6, 10, 2, 2,
	1, 4, 8, 4, 26, 4, 3, 8, 4, 1, 1, 12, 4, 6, 8, 6, 2, 3, 2, 5,
	7, 8, 1, 4, 4, 34, 7, 4, 8, 6, 3, 9, 7, 6, 2, 4, 7, 10, 10, 1,
	6, 65, 2, 1, 5, 8, 1, 7, 4, 7, 2, 2, 3, 7, 1, 1, 9, 6, 2, 12,
	6, 5, 9, 2, 10, 21, 4, 2, 5, 7, 4, 2, 10, 3, 2, 3, 1, 3, 1, 1,
	10, 2, 3, 1, 1, 4, 6, 6, 35, 4, 2, 8, 4, 4, 6, 4, 7, 2, 8, 6,
	5, 2, 7, 8, 3, 3, 4, 7, 5, 18, 5, 2, 1, 1, 4, 4, 2, 1, 9, 7,
	4, 5, 3, 4, 1, 2, 6, 9, 104, 4, 1, 3, 4, 2, 1, 5, 9, 5, 6, 5,
	7, 9, 2, 9, 1, 7, 5, 1, 7, 40, 1, 1, 9, 8, 1, 2, 6, 6, 1, 1,
	7, 7, 4, 4, 9, 8, 5, 1, 5, 1, 1, 4, 8, 4, 28, 2, 12, 8, 9, 7,
	9, 4, 2, 8, 9, 2, 5, 8, 1, 1, 5, 2, 1, 5, 3, 7, 1, 2, 6, 4,
	4, 3, 4, 1, 7, 8, 1, 6, 12, 90, 4, 2, 8, 10, 3, 4, 1, 4, 4, 1,
	1, 6, 7, 2, 1, 3, 1, 11, 4, 32, 5, 2, 1, 6, 7, 12, 2, 1, 9, 5,
	1, 1, 4, 1, 3, 2, 3, 13, 1, 8, 1, 8, 7, 4, 4, 24, 1, 6, 4, 1,
	6, 10, 6, 4, 1, 2, 7, 8, 4, 5, 1, 9, 1, 5, 9, 2, 6, 10, 4, 6,
]
const DIRECTORY_BLANK_AFTER: Dictionary = {78: 132, 248: 150, 329: 114}
const MUSIC_PERIOD: float = 60.0
const MUSIC_SYNC_CHECK_USEC: int = 500000
const MUSIC_RESYNC_THRESHOLD: float = 0.25
const MUSIC_MAX_RATE_CORRECTION: float = 0.005
const OUTPUT_HD := Vector2i(1280, 720)
const OUTPUT_FHD := Vector2i(1920, 1080)
const OUTPUT_QHD := Vector2i(2560, 1440)
const OUTPUT_UHD := Vector2i(3840, 2160)
const AA_QUALITY_LABELS: Array[String] = ["PREVIOUS", "MSAA 4X", "BALANCED", "HIGH", "ULTRA"]
const GUIDE_SEGMENT_COUNT: int = 64
const RIBBON_BAND_HEIGHT: float = 0.246
const RIBBON_BAND_GAP: float = 0.045

# Создание сцены и материалов.
func _ready() -> void:
	_clock_start_ticks = Time.get_ticks_msec()
	_load_clock_font()
	_prepare_marker_font()
	_ring_shader = Shader.new()
	_ring_shader.code = """
shader_type spatial;
render_mode unshaded, cull_disabled;

uniform vec4 ring_color : source_color = vec4(0.2, 0.8, 0.75, 1.0);
uniform float progress : hint_range(0.0, 1.0) = 1.0;
uniform float brightness = 1.0;

void fragment() {
	if (UV.x >= progress) {
		discard;
	}
	ALBEDO = ring_color.rgb * brightness;
}
"""
	_create_ring_glow_shader()
	_create_environment()
	_create_camera()
	_create_detail_material()
	_create_clock()
	_create_number_train()
	_create_ring_labels()
	_create_dynamic_details()
	_create_lens_flare()
	_create_2d_overlay()
	_create_time_menu()
	_configure_standalone()
	_create_music_player()
	_process(0.0)

func _create_environment() -> void:
	var world := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color.BLACK
	world.environment = environment
	add_child(world)

func _create_camera() -> void:
	_camera = Camera3D.new()
	_camera.name = "ClockCamera"
	_camera.keep_aspect = Camera3D.KEEP_HEIGHT
	_camera.near = 0.05
	_update_camera_distance()
	_camera.fov = rad_to_deg(2.0 * atan(_base_camera_tangent))
	add_child(_camera)
	_camera.current = true

# Перспективная камера с сохранением базового масштаба колец.
func _update_camera_distance() -> void:
	var multiplier: float = perspective_distance_multiplier if enhanced_perspective else 1.0
	var minimum_distance: float = maxf(REFERENCE_MARKER_FRONT_DEPTH, time_marker_front_depth) + absf(counter_travel_amplitude) + 12.0
	var distance: float = maxf(camera_distance * multiplier, minimum_distance)
	if not is_equal_approx(distance, _camera_orbit_radius) or _base_camera_tangent <= 0.0:
		_camera_orbit_radius = distance
		_base_camera_tangent = tan(deg_to_rad(20.0)) * 11.5 / distance
	var rear_depth: float = time_marker_front_depth - float(maxi(time_marker_count, 4) - 1) * time_marker_spacing
	var far_plane: float = maxf(320.0, distance + absf(rear_depth) + absf(counter_travel_amplitude) + 100.0)
	if not is_equal_approx(_camera.far, far_plane):
		_camera.far = far_plane

func _create_clock() -> void:
	_clock_assembly = Node3D.new()
	_clock_assembly.name = "ClockAssembly"
	add_child(_clock_assembly)
	var clock: Node3D = _clock_assembly
	_guide_root = Node3D.new()
	_guide_root.name = "GuideAssembly"
	add_child(_guide_root)

	var hour_white_radius: float = HOURS_RADIUS - HOURS_WIDTH * 0.5
	_add_ring(clock, "HoursWhiteCircle", hour_white_radius, 0.014,
		inner_hours_ring_depth + 0.008, Color("#b7c8ca"), 0.90)
	_hours_material = _add_ring(clock, "HoursProgress", HOURS_RADIUS,
		HOURS_WIDTH, inner_hours_ring_depth, Color("#21b6a5"), 1.0)

	var minute_white_radius: float = MINUTES_RADIUS + MINUTES_WIDTH * 0.5
	_add_ring(clock, "MinutesWhiteCircle", minute_white_radius, 0.022,
		middle_minutes_ring_depth + 0.008, Color("#d0e7e6"), 1.04)
	_minutes_material = _add_ring(clock, "MinutesProgress", MINUTES_RADIUS,
		MINUTES_WIDTH, middle_minutes_ring_depth, Color("#55c5b7"), 1.08)

	_second_material = _add_ring(clock, "SecondsProgress", SECONDS_RADIUS,
		SECONDS_WIDTH, seconds_ring_depth + 0.008, Color.WHITE, 1.0)

	_add_glow_ring(clock, "HoursWhiteGlow", hour_white_radius, 0.10,
		inner_hours_ring_depth - 0.006, Color("#8ab8b8"), 0.09)
	_hours_glow = _add_glow_ring(clock, "HoursProgressGlow", HOURS_RADIUS,
		HOURS_WIDTH + 0.20, inner_hours_ring_depth - 0.006, Color("#26d8b8"), 0.24)

	_add_glow_ring(clock, "MinutesWhiteGlow", minute_white_radius, 0.12,
		middle_minutes_ring_depth - 0.006, Color("#a2e3e1"), 0.14)
	_minutes_glow = _add_glow_ring(clock, "MinutesProgressGlow", MINUTES_RADIUS,
		MINUTES_WIDTH + 0.16, middle_minutes_ring_depth - 0.006, Color("#5ce6d0"), 0.25)

	_seconds_glow = _add_glow_ring(clock, "SecondsProgressGlow", SECONDS_RADIUS,
		0.10, seconds_ring_depth, Color("#d5eeee"), 0.15)

	_create_ribbons(_guide_root)

func _add_ring(parent: Node3D, ring_name: String, radius: float,
	width: float, depth: float, color: Color, brightness: float) -> ShaderMaterial:
	var ring := MeshInstance3D.new()
	ring.name = ring_name
	ring.mesh = _make_ring_mesh(radius, width)
	ring.position.z = depth

	var material := ShaderMaterial.new()
	material.shader = _ring_shader
	material.set_shader_parameter("ring_color", color)
	material.set_shader_parameter("brightness", brightness)
	material.set_shader_parameter("progress", 1.0)
	ring.material_override = material
	parent.add_child(ring)
	return material

# Прозрачное свечение вдоль активных участков колец.
func _create_ring_glow_shader() -> void:
	_ring_glow_shader = Shader.new()
	_ring_glow_shader.code = """
shader_type spatial;
render_mode unshaded, cull_disabled, blend_add, depth_draw_never, shadows_disabled;

uniform vec4 glow_color : source_color = vec4(0.2, 0.85, 0.75, 1.0);
uniform float progress : hint_range(0.0, 1.0) = 1.0;
uniform float base_strength = 0.2;
uniform float intensity = 1.0;
uniform float edge_definition : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	if (UV.x >= progress) {
		discard;
	}
	float radial = abs(UV.y * 2.0 - 1.0);
	float radial_squared = radial * radial;
	float original_falloff = exp(-radial_squared * 5.0) * (1.0 - smoothstep(0.7, 1.0, radial));
	float narrow_core = exp(-radial_squared * 9.0);
	float soft_outer = exp(-radial_squared * 2.7);
	float defined_falloff = (narrow_core * 0.82 + soft_outer * 0.18) * (1.0 - smoothstep(0.7, 1.0, radial));
	float falloff = mix(original_falloff, defined_falloff, edge_definition);
	ALBEDO = glow_color.rgb;
	ALPHA = falloff * base_strength * intensity;
}
"""

func _add_glow_ring(parent: Node3D, ring_name: String, radius: float,
	width: float, depth: float, color: Color, strength: float) -> ShaderMaterial:
	var ring := MeshInstance3D.new()
	ring.name = ring_name
	ring.mesh = _make_ring_mesh(radius, width)
	ring.position.z = depth
	ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

	var material := ShaderMaterial.new()
	material.shader = _ring_glow_shader
	material.set_shader_parameter("glow_color", color)
	material.set_shader_parameter("base_strength", strength)
	material.set_shader_parameter("progress", 1.0)
	ring.material_override = material
	parent.add_child(ring)
	_glow_materials.append(material)
	return material

func _update_ring_glow() -> void:
	var intensity: float = ring_glow_intensity if show_ring_glow else 0.0

	if not is_equal_approx(intensity, _last_glow_intensity):
		for material in _glow_materials:
			material.set_shader_parameter("intensity", intensity)
		_last_glow_intensity = intensity

	_minutes_glow.set_shader_parameter("progress", minutes_phase)
	_hours_glow.set_shader_parameter("progress", hours_phase)
	_seconds_glow.set_shader_parameter("progress", second_phase)

# Построение кольца с угловой UV-координатой.
func _make_ring_mesh(radius: float, width: float) -> ArrayMesh:
	var vertices := PackedVector3Array()
	var uvs := PackedVector2Array()
	var indices := PackedInt32Array()

	var inner: float = radius - width * 0.5
	var outer: float = radius + width * 0.5

	for i in range(SEGMENTS + 1):
		var phase: float = float(i) / float(SEGMENTS)
		var angle: float = phase * TAU
		var direction := Vector3(sin(angle), cos(angle), 0.0)
		vertices.append(direction * inner)
		vertices.append(direction * outer)
		uvs.append(Vector2(phase, 0.0))
		uvs.append(Vector2(phase, 1.0))

		if i < SEGMENTS:
			var a: int = i * 2
			indices.append_array(PackedInt32Array([
				a, a + 1, a + 2, a + 1, a + 3, a + 2
			]))

	var arrays: Array = []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_INDEX] = indices

	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh

# Пространственный ряд с фиксированными позициями символов.
func _create_number_train() -> void:
	var train := Node3D.new()
	train.name = "TimeMarkers"
	add_child(train)
	var display_font: Font = _marker_font if _marker_font != null else ThemeDB.fallback_font
	var resolution: int = maxi(1, marker_font_resolution)
	var nominal_small_size: int = maxi(12, roundi(float(counter_font_size) * frame_size_ratio))
	var large_size: int = counter_font_size * resolution
	var small_size: int = nominal_small_size * resolution
	var marker_pixel_size: float = 0.009 / float(resolution)

	for i in range(maxi(time_marker_count, CENTER_COUNTER_INDEX + 1)):
		var group := FixedTimeText3D.new()
		group.name = "TimeMarker%d" % (i + 1)
		train.add_child(group)
		var rear_index: int = maxi(0, i - CENTER_COUNTER_INDEX)
		var intensity: float = maxf(0.35, pow(0.94, float(rear_index)))
		var base_color := Color("#d5f0f3")
		var text_color := Color(base_color.r * intensity, base_color.g * intensity,
			base_color.b * intensity, 1.0)
		group.configure(display_font, ":00:00", 0, 3, large_size, small_size,
			marker_pixel_size, text_color, text_color, 0.085, false)
		_number_groups.append(group)
		_marker_bounds = group.text_bounds

# Плавное сопряжение ограничений зума без выхода за границы кадра.
func _eased_zoom_max(a: float, b: float, width: float) -> float:
	var maximum: float = maxf(a, b)
	if width <= 0.0:
		return maximum
	var difference: float = absf(a - b)
	if difference >= width:
		return maximum
	var blend: float = 1.0 - difference / width
	return maximum + width * blend * blend * blend / 6.0

# Камера сохраняет прежнюю композицию независимо от длины нового ряда.
func _calculate_clock_tangent(travel: float, easing_width: float) -> float:
	var tangent: float = _base_camera_tangent
	if not use_previous_camera_zoom:
		return tangent
	var viewport_size: Vector2 = get_viewport().get_visible_rect().size
	if viewport_size.x <= 0.0 or viewport_size.y <= 0.0:
		return tangent
	var aspect: float = viewport_size.x / viewport_size.y
	var corners := PackedVector2Array([
		_marker_bounds.position,
		Vector2(_marker_bounds.end.x, _marker_bounds.position.y),
		_marker_bounds.end,
		Vector2(_marker_bounds.position.x, _marker_bounds.end.y)
	])
	for i in range(REFERENCE_MARKER_COUNT):
		var depth: float = REFERENCE_MARKER_FRONT_DEPTH - float(i) * REFERENCE_MARKER_SPACING + travel
		var rear_index: int = maxi(0, i - CENTER_COUNTER_INDEX)
		var marker_scale: float = pow(REFERENCE_MARKER_FALLOFF, float(rear_index))
		for corner in corners:
			var reference_point := Vector3(corner.x * marker_scale, corner.y * marker_scale, depth)
			var point: Vector3 = _camera.to_local(to_global(reference_point))
			var camera_depth: float = -point.z
			if camera_depth <= _camera.near:
				continue
			tangent = _eased_zoom_max(tangent, absf(point.x) / (camera_depth * aspect * 0.94), easing_width)
			tangent = _eased_zoom_max(tangent, absf(point.y) / (camera_depth * 0.94), easing_width)
	return tangent

# Общие метрики рамки и безопасной области экрана.
func _update_composition_metrics(viewport_size: Vector2) -> void:
	var unit: float = viewport_size.y / 720.0
	var font_size: int = maxi(12, roundi(25.0 * unit))
	if _composition_font_size != font_size:
		_composition_font_size = font_size
		var font: Font = _overlay.clock_font
		_composition_font_height = font.get_height(font_size) if font != null else 0.0
		_composition_text_width = _overlay._fixed_text_width(font, "00:00:00", font_size) if font != null else 0.0
	_flare_safe_distance = 0.0
	if not show_2d_overlay or not protect_2d_clock_from_flare or not show_lens_flare or flare_intensity <= 0.0:
		return
	_flare_safe_center = viewport_size * Vector2(overlay_clock_x, overlay_clock_y)
	var radius: float = viewport_size.y * overlay_clock_radius
	var plate_width: float = maxf(radius * 2.12, _composition_text_width + 30.0 * unit)
	var plate_height: float = maxf(27.0 * unit, _composition_font_height + 3.0 * unit)
	var dial_extent: float = maxf(radius, Vector2(plate_width, plate_height).length() * 0.5)
	var glare_radius: float = 0.078 * flare_core_size
	if show_flare_veil and flare_veil_intensity > 0.0:
		glare_radius = maxf(glare_radius, flare_veil_radius)
	_flare_safe_distance = dial_extent + glare_radius * flare_size * viewport_size.y + flare_clock_clearance_at_720p * unit

func _clock_composition_region(viewport_size: Vector2) -> Rect2:
	if not keep_clock_inside_guides or not show_2d_overlay or viewport_size.x < 4.0 or viewport_size.y < 4.0:
		return Rect2()
	var unit: float = viewport_size.y / 720.0
	var margin: float = clock_region_margin_at_720p * unit
	var plate_height: float = maxf(27.0 * unit, _composition_font_height + 3.0 * unit)
	var low := Vector2(margin, margin)
	var high := Vector2(viewport_size.x * overlay_clock_x - 4.4 * unit - margin,
		viewport_size.y * overlay_clock_y - plate_height * 0.29 - margin)
	if high.x <= low.x or high.y <= low.y:
		return Rect2()
	return Rect2(low, high - low)

func _clock_composition_target(region: Rect2, viewport_size: Vector2) -> Vector2:
	if region.size.x <= 0.0 or region.size.y <= 0.0:
		return viewport_size * 0.5
	var anchor := Vector2(clampf(clock_region_anchor.x, 0.20, 0.80),
		clampf(clock_region_anchor.y, 0.20, 0.80))
	return region.position + region.size * anchor

# Пределы положения дальнего тайм-маркера в экранных координатах.
func _reticle_screen_region(viewport_size: Vector2) -> Rect2:
	var extent: Vector2 = viewport_size
	if show_2d_overlay:
		extent *= Vector2(overlay_clock_x, overlay_clock_y)
	var low := Vector2(clampf(minf(reticle_min_position.x, reticle_max_position.x), 0.0, 1.0),
		clampf(minf(reticle_min_position.y, reticle_max_position.y), 0.0, 1.0)) * extent
	var high := Vector2(clampf(maxf(reticle_min_position.x, reticle_max_position.x), 0.0, 1.0),
		clampf(maxf(reticle_min_position.y, reticle_max_position.y), 0.0, 1.0)) * extent
	if _flare_safe_distance > 0.0 and high.distance_to(_flare_safe_center) < _flare_safe_distance:
		var dx: float = maxf(0.0, _flare_safe_center.x - high.x)
		var dy: float = maxf(0.0, _flare_safe_center.y - high.y)
		var safe_x: float = _flare_safe_center.x - sqrt(maxf(0.0, _flare_safe_distance * _flare_safe_distance - dy * dy))
		var safe_y: float = _flare_safe_center.y - sqrt(maxf(0.0, _flare_safe_distance * _flare_safe_distance - dx * dx))
		if safe_x >= low.x + 1.0 and (safe_y < low.y + 1.0 or high.x - safe_x <= high.y - safe_y):
			high.x = safe_x
		elif safe_y >= low.y + 1.0:
			high.y = safe_y
	return Rect2(low, high - low)

# Ограничение амплитуды орбиты по всей фазе, без покадрового отсечения.
func _reticle_orbit_limits(yaw_amplitude: float, pitch_amplitude: float,
	viewport_size: Vector2, composition_region: Rect2) -> Vector4:
	var original := Vector4(-yaw_amplitude, yaw_amplitude, -pitch_amplitude, pitch_amplitude)
	if not limit_reticle_travel or viewport_size.x < 4.0 or viewport_size.y < 4.0 or _number_groups.is_empty():
		return original
	var bounds: Rect2 = _reticle_screen_region(viewport_size)
	if bounds.size.x < 1.0 or bounds.size.y < 1.0:
		return original
	var rear_depth: float = time_marker_front_depth - float(_number_groups.size() - 1) * time_marker_spacing
	var travel: float = absf(counter_travel_amplitude)
	var rear_min: float = rear_depth - travel
	var rear_max: float = rear_depth + travel
	var absolute_depth: float = maxf(absf(rear_min), absf(rear_max))
	if absolute_depth <= 0.0001:
		return original
	var minimum_cosine: float = cos(yaw_amplitude) * cos(pitch_amplitude)
	var distance: float = _camera_orbit_radius
	var depth_min: float = distance - maxf(maxf(rear_min, rear_max), maxf(rear_min * minimum_cosine, rear_max * minimum_cosine))
	var depth_max: float = distance - minf(minf(rear_min, rear_max), minf(rear_min * minimum_cosine, rear_max * minimum_cosine))
	if depth_min <= _camera.near:
		return original
	var screen_center: Vector2 = viewport_size * 0.5
	var shift: Vector2 = _clock_composition_target(composition_region, viewport_size) - screen_center
	var base_a: Vector2 = screen_center + shift * distance / depth_min
	var base_b: Vector2 = screen_center + shift * distance / depth_max
	var base_min := Vector2(minf(base_a.x, base_b.x), minf(base_a.y, base_b.y))
	var base_max := Vector2(maxf(base_a.x, base_b.x), maxf(base_a.y, base_b.y))
	var factor: float = 2.0 * depth_min * _base_camera_tangent / (absolute_depth * viewport_size.y)
	var left: float = minf(yaw_amplitude, asin(clampf((base_min.x - bounds.position.x) * factor, 0.0, 1.0)))
	var right: float = minf(yaw_amplitude, asin(clampf((bounds.end.x - base_max.x) * factor, 0.0, 1.0)))
	var top: float = minf(pitch_amplitude, asin(clampf((base_min.y - bounds.position.y) * factor, 0.0, 1.0)))
	var bottom: float = minf(pitch_amplitude, asin(clampf((bounds.end.y - base_max.y) * factor, 0.0, 1.0)))
	if rear_max <= 0.0:
		return Vector4(-left, right, -bottom, top)
	if rear_min >= 0.0:
		return Vector4(-right, left, -top, bottom)
	var symmetric_yaw: float = minf(left, right)
	var symmetric_pitch: float = minf(top, bottom)
	return Vector4(-symmetric_yaw, symmetric_yaw, -symmetric_pitch, symmetric_pitch)

# Компоновка колец внутри области, ограниченной экранными направляющими.
func _apply_safe_clock_composition(tangent: float, easing_width: float,
	viewport_size: Vector2, region: Rect2) -> float:
	if region.size.x <= 0.0 or region.size.y <= 0.0:
		return tangent
	var low: Vector2 = region.position
	var high: Vector2 = region.end
	var screen_center: Vector2 = viewport_size * 0.5
	var target_shift: Vector2 = _clock_composition_target(region, viewport_size) - screen_center
	var camera_basis: Basis = _camera.transform.basis
	var inverse_basis: Basis = camera_basis.inverse()
	var orbit_position: Vector3 = _camera.position
	var center_depth: float = (inverse_basis * orbit_position).z
	if center_depth <= _camera.near:
		return tangent
	var radius: float = SECONDS_RADIUS + 0.10
	var nearest_depth: float = maxf(inner_hours_ring_depth, maxf(middle_minutes_ring_depth, seconds_ring_depth)) + 0.03
	var farthest_depth: float = minf(inner_hours_ring_depth, minf(middle_minutes_ring_depth, seconds_ring_depth)) - 0.03
	for depth in [nearest_depth, farthest_depth]:
		for x in [-radius, radius]:
			for y in [-radius, radius]:
				var point: Vector3 = inverse_basis * (_clock_assembly.transform * Vector3(x, y, depth) - orbit_position)
				var point_depth: float = -point.z
				if point_depth <= _camera.near:
					continue
				var base: Vector2 = screen_center + target_shift * center_depth / point_depth
				var coefficient := Vector2(point.x, -point.y) * viewport_size.y / (2.0 * point_depth)
				var room_x: float = high.x - base.x if coefficient.x >= 0.0 else base.x - low.x
				var room_y: float = high.y - base.y if coefficient.y >= 0.0 else base.y - low.y
				tangent = _eased_zoom_max(tangent, absf(coefficient.x) / maxf(room_x, 1.0), easing_width)
				tangent = _eased_zoom_max(tangent, absf(coefficient.y) / maxf(room_y, 1.0), easing_width)
	tangent = minf(tangent, tan(deg_to_rad(75.0)))
	var world_per_pixel: float = 2.0 * center_depth * tangent / viewport_size.y
	_camera.position = orbit_position - camera_basis.x * target_shift.x * world_per_pixel + camera_basis.y * target_shift.y * world_per_pixel
	return tangent

# Единый источник времени для всех колец и тайм-кодов.
func _sample_time() -> void:
	var frame_position: float = 0.0
	if clock_time_mode == 0:
		_preview_last_mode = 0
		var unix_now: float = Time.get_unix_time_from_system()
		var unix_second: int = floori(unix_now)
		if unix_second != _offset_sample_second:
			var zone: Dictionary = Time.get_time_zone_from_system()
			_utc_offset_seconds = float(zone["bias"]) * 60.0
			_offset_sample_second = unix_second
		frame_position = fposmod(unix_now + _utc_offset_seconds, 86400.0) * float(CLOCK_FPS)
	else:
		var signature := Vector4i(preview_hour, preview_minute, preview_second, preview_frame)
		var now_usec: int = Time.get_ticks_usec()
		if clock_time_mode != _preview_last_mode or signature != _preview_signature:
			_preview_signature = signature
			_preview_last_mode = clock_time_mode
			_preview_start_usec = now_usec
		var base_seconds: int = preview_hour * 3600 + preview_minute * 60 + preview_second
		frame_position = float(base_seconds * CLOCK_FPS + preview_frame)
		if clock_time_mode == 1:
			frame_position += float(now_usec - _preview_start_usec) * float(CLOCK_FPS) / 1000000.0

	_local_frame_position = fposmod(frame_position, 86400.0 * float(CLOCK_FPS))
	_local_frame_index = floori(_local_frame_position)
	var whole_seconds: int = floori(float(_local_frame_index) / float(CLOCK_FPS))
	hours = floori(float(whole_seconds) / 3600.0)
	minutes = floori(float(posmod(whole_seconds, 3600)) / 60.0)
	seconds = posmod(whole_seconds, 60)
	frames = posmod(_local_frame_index, CLOCK_FPS)
	second_phase = fposmod(_local_frame_position, float(CLOCK_FPS)) / float(CLOCK_FPS)
	minutes_phase = fposmod(_local_frame_position, 3600.0 * float(CLOCK_FPS)) / (3600.0 * float(CLOCK_FPS))
	hours_phase = fposmod(_local_frame_position, 43200.0 * float(CLOCK_FPS)) / (43200.0 * float(CLOCK_FPS))

	if _local_frame_index != _last_timecode_frame:
		_cached_timecode = "%02d:%02d:%02d:%02d" % [hours, minutes, seconds, frames]
		_last_timecode_frame = _local_frame_index

func full_time() -> String:
	return _cached_timecode

# Загрузка шрифта и пространственные подписи на концах колец.
func _load_clock_font() -> void:
	if ResourceLoader.exists(clock_font_path):
		var requested_font := ResourceLoader.load(clock_font_path) as Font
		if requested_font != null:
			clock_font = requested_font
			return

	if clock_font == null:
		push_warning("Clock font not found: " + clock_font_path + ". Using the default font.")

# Отдельный шрифт высокого разрешения для пространственных маркеров.
func _prepare_marker_font() -> void:
	var source_font: Font = clock_font if clock_font != null else ThemeDB.fallback_font
	_marker_font = source_font
	if source_font is FontFile:
		var sharp_font: FontFile = source_font.duplicate() as FontFile
		if sharp_font != null:
			sharp_font.generate_mipmaps = true
			sharp_font.multichannel_signed_distance_field = use_msdf_marker_font
			if use_msdf_marker_font:
				sharp_font.msdf_size = 96
				sharp_font.msdf_pixel_range = 12
			_marker_font = sharp_font

func _create_ring_labels() -> void:
	var labels_root := Node3D.new()
	labels_root.name = "RingEndpointLabels"
	_clock_assembly.add_child(labels_root)
	var display_font: Font = clock_font if clock_font != null else ThemeDB.fallback_font
	var primary_starts := PackedInt32Array([0, 3, 6])

	for i in range(3):
		var group := FixedTimeText3D.new()
		group.name = ["HoursLabel", "MinutesLabel", "SecondsLabel"][i]
		labels_root.add_child(group)
		group.configure(display_font, "00:00:00:00", primary_starts[i], 2,
			44, 24, 0.004, Color("#d5f0f3"), Color("#98b5b7"), 0.025, true)
		_endpoint_groups.append(group)

	_create_guide_timecode_texture(display_font)
	var timecode_train := Node3D.new()
	timecode_train.name = "GuideScrollingTimecodes"
	_guide_root.add_child(timecode_train)

	for i in range(GUIDE_TIMECODE_COUNT):
		var code := Sprite3D.new()
		code.name = "ScrollingTimecode%d" % (i + 1)
		code.texture = _guide_text_viewport.get_texture()
		code.pixel_size = 0.002
		code.centered = true
		code.billboard = BaseMaterial3D.BILLBOARD_DISABLED
		code.shaded = false
		code.transparent = true
		code.visible = false
		code.modulate = Color("#9ab2b0")
		code.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		timecode_train.add_child(code)
		_guide_scrolling_labels.append(code)

# Общая текстура направляющих для уменьшения количества отрисовок.
func _create_guide_timecode_texture(display_font: Font) -> void:
	_guide_text_canvas = GuideTextCanvas.new()
	_guide_text_canvas.configure(display_font, 48)
	_guide_text_viewport = SubViewport.new()
	_guide_text_viewport.name = "FixedGuideTextViewport"
	_guide_text_viewport.disable_3d = true
	_guide_text_viewport.transparent_bg = true
	_guide_text_viewport.size = _guide_text_canvas.texture_size
	_guide_text_viewport.render_target_update_mode = SubViewport.UPDATE_ONCE
	add_child(_guide_text_viewport)
	_guide_text_viewport.add_child(_guide_text_canvas)

func _place_ring_label(index: int, phase: float, radius: float, depth: float) -> void:
	var group: FixedTimeText3D = _endpoint_groups[index]
	var angle: float = phase * TAU
	var radial := Vector3(sin(angle), cos(angle), 0.0)
	group.position = radial * (radius + 0.16) + Vector3(0.0, 0.0, depth + 0.035)
	group.set_value(full_time())

func _update_ring_labels() -> void:
	_endpoint_groups[0].visible = show_ring_labels
	_endpoint_groups[1].visible = show_ring_labels
	_endpoint_groups[2].visible = show_ring_labels and show_seconds_ring_label

	if show_ring_labels:
		_place_ring_label(0, hours_phase, HOURS_RADIUS, inner_hours_ring_depth)
		_place_ring_label(1, minutes_phase, MINUTES_RADIUS, middle_minutes_ring_depth)
		if show_seconds_ring_label:
			_place_ring_label(2, second_phase, SECONDS_RADIUS, seconds_ring_depth)

# Непрерывная прокрутка тайм-кодов без исчезновения у лент.
func _update_guide_timecodes(elapsed: float) -> void:
	var spacing: float = maxf(guide_timecode_spacing, 0.10)
	var shift: float = fposmod(elapsed * guide_timecode_speed, spacing)
	if not show_spatial_details:
		if _guide_texture_visible:
			for label in _guide_scrolling_labels:
				label.visible = false
		_guide_texture_visible = false
		_guide_text_viewport.render_target_update_mode = SubViewport.UPDATE_DISABLED
		return
	var text_changed: bool = _guide_text_canvas.set_value(full_time())
	if text_changed or not _guide_texture_visible:
		_guide_text_viewport.render_target_update_mode = SubViewport.UPDATE_ONCE
	_guide_texture_visible = true
	var count: int = _guide_scrolling_labels.size()
	var viewport_rect: Rect2 = get_viewport().get_visible_rect()
	var visible_rect: Rect2 = viewport_rect.grow(viewport_rect.size.x * 0.18)

	for i in range(count):
		var label: Sprite3D = _guide_scrolling_labels[i]
		var x: float = (float(i) - float(count - 1) * 0.5) * spacing - shift
		label.position = Vector3(x * _guide_plane_scale, GUIDE_Y * _guide_plane_scale,
			0.025)
		label.scale = Vector3(_guide_plane_scale, _guide_plane_scale, 1.0)

		var on_screen: bool = false

		if show_spatial_details and not _camera.is_position_behind(label.global_position):
			on_screen = visible_rect.has_point(_camera.unproject_position(label.global_position))

		label.visible = on_screen


func _left_guide_y() -> float:
	return GUIDE_Y + GUIDE_SEPARATION * 0.5

func _right_guide_y() -> float:
	return GUIDE_Y - GUIDE_SEPARATION * 0.5

func _ribbon_inner_edge() -> float:
	return GUIDE_INNER_EDGE + maxf(guide_indicator_length, 0.01)

# Материал и неподвижные горизонтальные ленты.
func _create_detail_material() -> void:
	_detail_material = StandardMaterial3D.new()
	_detail_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_detail_material.cull_mode = BaseMaterial3D.CULL_DISABLED
	_detail_material.vertex_color_use_as_albedo = true
	_detail_material.vertex_color_is_srgb = true
	_detail_material.albedo_color = Color.WHITE

	_indicator_material = StandardMaterial3D.new()
	_indicator_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_indicator_material.cull_mode = BaseMaterial3D.CULL_DISABLED
	_indicator_material.vertex_color_use_as_albedo = true
	_indicator_material.vertex_color_is_srgb = true
	_indicator_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_indicator_material.albedo_color = Color.WHITE

func _create_ribbons(parent: Node3D) -> void:
	var mesh := ImmediateMesh.new()
	mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES, _detail_material)

	var center_color := Color("#1bac98")
	var edge_color := Color("#0c534c")
	var outer_x: float = maxf(ribbon_extent, MIN_RIBBON_EXTENT)

	for direction_index in range(2):
		var direction: float = -1.0 if direction_index == 0 else 1.0
		var inner_edge: float = _ribbon_inner_edge()
		var x_near: float = direction * inner_edge
		var x_fade: float = direction * (inner_edge + 15.0)
		var x_far: float = direction * outer_x

		for band in range(2):
			var band_height: float = RIBBON_BAND_HEIGHT
			var offset: float = 0.018 + float(band) * (RIBBON_BAND_HEIGHT + RIBBON_BAND_GAP)
			var bottom: float
			var top: float

			if direction_index == 0:
				bottom = _left_guide_y() + offset
				top = bottom + band_height
			else:
				top = _right_guide_y() - offset
				bottom = top - band_height

			var z: float = -0.018

			_emit_quad_gradient(mesh,
				Vector3(x_near, bottom, z),
				Vector3(x_fade, bottom, z),
				Vector3(x_fade, top, z),
				Vector3(x_near, top, z),
				center_color, edge_color, edge_color, center_color
			)

			_emit_quad(mesh,
				Vector3(x_fade, bottom, z),
				Vector3(x_far, bottom, z),
				Vector3(x_far, top, z),
				Vector3(x_fade, top, z),
				edge_color
			)

	mesh.surface_end()

	_ribbon_instance = MeshInstance3D.new()
	_ribbon_instance.name = "HorizontalRibbons"
	_ribbon_instance.mesh = mesh
	_ribbon_instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(_ribbon_instance)

func _create_dynamic_details() -> void:
	_detail_mesh = ImmediateMesh.new()
	_details_instance = MeshInstance3D.new()
	_details_instance.name = "SpatialDetails"
	_details_instance.mesh = _detail_mesh
	_details_instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_details_instance)

	_indicator_mesh = ImmediateMesh.new()
	_indicator_instance = MeshInstance3D.new()
	_indicator_instance.name = "TransparentGuideIndicators"
	_indicator_instance.mesh = _indicator_mesh
	_indicator_instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_guide_root.add_child(_indicator_instance)

# Общие функции построения динамической геометрии.
func _emit_vertex(mesh: ImmediateMesh, point: Vector3, color: Color) -> void:
	mesh.surface_set_color(color)
	mesh.surface_add_vertex(point)

func _emit_quad_gradient(mesh: ImmediateMesh, a: Vector3, b: Vector3,
	c: Vector3, d: Vector3, ca: Color, cb: Color, cc: Color, cd: Color) -> void:
	_emit_vertex(mesh, a, ca)
	_emit_vertex(mesh, b, cb)
	_emit_vertex(mesh, c, cc)
	_emit_vertex(mesh, a, ca)
	_emit_vertex(mesh, c, cc)
	_emit_vertex(mesh, d, cd)

func _emit_quad(mesh: ImmediateMesh, a: Vector3, b: Vector3,
	c: Vector3, d: Vector3, color: Color) -> void:
	_emit_quad_gradient(mesh, a, b, c, d, color, color, color, color)

func _line_side(direction: Vector3, point: Vector3) -> Vector3:
	var side: Vector3 = direction.cross(_camera.position - point)
	if side.length_squared() < 0.000001:
		side = direction.cross(Vector3.UP)
	if side.length_squared() < 0.000001:
		side = direction.cross(Vector3.RIGHT)
	return side.normalized()

func _emit_line(mesh: ImmediateMesh, a: Vector3, b: Vector3,
	width: float, color: Color) -> void:
	var direction: Vector3 = b - a
	if direction.length_squared() < 0.00000001:
		return

	var side_a: Vector3 = _line_side(direction, a) * width * 0.5
	var side_b: Vector3 = _line_side(direction, b) * width * 0.5
	_emit_quad(mesh, a - side_a, b - side_b,
		b + side_b, a + side_a, color)

# Квадратичная кривая Безье с одним изгибом.
func _emit_quadratic_curve(mesh: ImmediateMesh, p0: Vector3, p1: Vector3,
	p2: Vector3, width: float, color: Color) -> void:
	var points := PackedVector3Array()
	var edges := PackedVector3Array()

	for step in range(CONNECTOR_STEPS + 1):
		var t: float = float(step) / float(CONNECTOR_STEPS)
		var u: float = 1.0 - t
		var point: Vector3 = p0 * (u * u) + p1 * (2.0 * u * t) + p2 * (t * t)
		var tangent: Vector3 = (p1 - p0) * (2.0 * u) + (p2 - p1) * (2.0 * t)

		if tangent.length_squared() < 0.000001:
			tangent = p2 - p0

		points.append(point)
		edges.append(_line_side(tangent, point) * width * 0.5)

	for step in range(CONNECTOR_STEPS):
		_emit_quad(
			mesh,
			points[step] - edges[step],
			points[step + 1] - edges[step + 1],
			points[step + 1] + edges[step + 1],
			points[step] + edges[step],
			color
		)

func _emit_dot(mesh: ImmediateMesh, center: Vector3,
	radius: float, color: Color) -> void:
	var right: Vector3 = _camera.transform.basis.x.normalized()
	var up: Vector3 = _camera.transform.basis.y.normalized()

	for i in range(8):
		var a: float = TAU * float(i) / 8.0
		var b: float = TAU * float(i + 1) / 8.0
		var p1: Vector3 = center + radius * (right * cos(a) + up * sin(a))
		var p2: Vector3 = center + radius * (right * cos(b) + up * sin(b))
		_emit_vertex(mesh, center, color)
		_emit_vertex(mesh, p1, color)
		_emit_vertex(mesh, p2, color)

# Кривые, соединяющие четвёртый счётчик с концами колец.
func _emit_ring_connector(mesh: ImmediateMesh, start: Vector3,
	phase: float, radius: float, depth: float, bend: float,
	width: float, color: Color) -> void:
	var angle: float = phase * TAU
	var radial := Vector3(sin(angle), cos(angle), 0.0)
	var tangent := Vector3(cos(angle), -sin(angle), 0.0)
	var endpoint: Vector3 = _clock_assembly.transform * (radial * radius + Vector3(0.0, 0.0, depth))
	radial = _clock_assembly.basis * radial
	tangent = _clock_assembly.basis * tangent
	var control: Vector3 = start.lerp(endpoint, 0.5) + tangent * bend

	_emit_quadratic_curve(mesh, start, control, endpoint, width, color)
	_emit_line(mesh, endpoint - radial * 0.065,
		endpoint + radial * 0.065, width * 1.35, color)

	_emit_dot(mesh, endpoint, 0.022, color)

# Движущиеся точки и угловая рамка в глубине сцены.
func _emit_rear_reticle(mesh: ImmediateMesh, center: Vector3) -> void:
	var right: Vector3 = _camera.transform.basis.x.normalized()
	var up: Vector3 = _camera.transform.basis.y.normalized()
	var size: float = RETICLE_HALF_SIZE * _rear_detail_scale
	var arm: float = 0.13 * _rear_detail_scale
	var color := Color("#a5c1c6")

	for i in range(4):
		var sx: float = -1.0 if i % 2 == 0 else 1.0
		var sy: float = -1.0 if i < 2 else 1.0
		var corner: Vector3 = center + right * size * sx + up * size * sy

		_emit_line(mesh, corner, corner - right * arm * sx, 0.041 * _rear_detail_scale, color)
		_emit_line(mesh, corner, corner - up * arm * sy, 0.041 * _rear_detail_scale, color)

func _emit_rear_dots(mesh: ImmediateMesh, center: Vector3,
	elapsed: float) -> void:
	var minimum_speed: float = maxf(dot_speed, 0.01)
	var terminal_speed: float = maxf(dot_max_speed, minimum_speed)
	var acceleration_time: float = maxf(dot_acceleration_seconds, 0.01)
	var emission_interval: float = maxf(dot_spacing, 0.01) / terminal_speed
	var emission_age: float = fposmod(elapsed, emission_interval)
	var lifetime: float = emission_interval * float(dots_per_side)

	for side_index in range(2):
		var side: float = -1.0 if side_index == 0 else 1.0

		for i in range(dots_per_side):
			var age: float = emission_age + float(i) * emission_interval
			var travelled: float = terminal_speed * age - (
				(terminal_speed - minimum_speed) * acceleration_time
				* (1.0 - exp(-age / acceleration_time))
			)
			var distance_from_center: float = (RETICLE_HALF_SIZE + 0.04 + travelled) * _rear_detail_scale
			var point: Vector3 = center + Vector3.UP * distance_from_center * side

			var progress: float = clampf(age / lifetime, 0.0, 1.0)
			var fade_in: float = smoothstep(0.0, 0.12, age)
			var fade_out: float = 1.0 - smoothstep(0.88, 1.0, progress)
			var brightness: float = lerpf(1.0, 0.40, progress) * fade_in * fade_out
			var color := Color("#a1b9be")
			color = Color(color.r * brightness, color.g * brightness,
				color.b * brightness, 1.0)

			_emit_dot(mesh, point, lerpf(0.048, 0.033, progress) * _rear_detail_scale, color)

# Тонкие направляющие и локальная анимация внутри зелёной шкалы.
func _emit_horizontal_guides(mesh: ImmediateMesh, elapsed: float) -> void:
	var guide_transform: Transform3D = _guide_root.transform
	var factor: float = _guide_plane_scale
	var left_y: float = _left_guide_y() * factor
	var right_y: float = _right_guide_y() * factor
	var edge: float = maxf(ribbon_extent, MIN_RIBBON_EXTENT) * factor
	var white := Color("#a7bcba")
	var inner_edge: float = _ribbon_inner_edge() * factor
	var guide_end: float = GUIDE_INNER_EDGE * factor

	_emit_line(mesh, guide_transform * Vector3(-edge, left_y, 0.0),
		guide_transform * Vector3(-guide_end, left_y, 0.0), 0.011 * factor, white)
	_emit_line(mesh, guide_transform * Vector3(guide_end, right_y, 0.0),
		guide_transform * Vector3(edge, right_y, 0.0), 0.011 * factor, white)

	_emit_line(mesh, guide_transform * Vector3(-guide_end, left_y, 0.0),
		guide_transform * Vector3(-guide_end, left_y + 0.105 * factor, 0.0), 0.012 * factor, white)
	_emit_line(mesh, guide_transform * Vector3(guide_end, right_y, 0.0),
		guide_transform * Vector3(guide_end, right_y - 0.090 * factor, 0.0), 0.010 * factor, Color("#91a4a4"))

	_emit_indicator_strip(_indicator_mesh, -inner_edge, -guide_end,
		left_y - 0.070 * factor, 0.008, elapsed)
	_emit_indicator_strip(_indicator_mesh, guide_end, inner_edge,
		right_y + 0.017 * factor, 0.008, elapsed)

# Два индикатора с полной прозрачностью в середине каждой шкалы.
func _emit_indicator_strip(mesh: ImmediateMesh, start_x: float, end_x: float,
	y: float, z: float, elapsed: float) -> void:
	var bar_height: float = 0.053 * _guide_plane_scale
	var span: float = maxf(end_x - start_x, 0.01)
	var middle: float = (start_x + end_x) * 0.5
	var track_color := Color(0.14, 0.37, 0.13, 0.32)
	var clear_color := Color(0.14, 0.37, 0.13, 0.0)

	_emit_quad_gradient(mesh,
		Vector3(start_x, y, z), Vector3(middle, y, z),
		Vector3(middle, y + bar_height, z), Vector3(start_x, y + bar_height, z),
		track_color, clear_color, clear_color, track_color)
	_emit_quad_gradient(mesh,
		Vector3(middle, y, z), Vector3(end_x, y, z),
		Vector3(end_x, y + bar_height, z), Vector3(middle, y + bar_height, z),
		clear_color, track_color, track_color, clear_color)

	var period: float = maxf(guide_cycle_seconds, 0.01)

	for i in range(GUIDE_SEGMENT_COUNT):
		var phase: float = fposmod(elapsed / period + float(i) / float(GUIDE_SEGMENT_COUNT), 1.0)
		var progress: float = 0.5 - cos(phase * PI) * 0.5
		var x: float = start_x + progress * span
		var pulse: float = sin(PI * phase)
		var dash_length: float = span / float(GUIDE_SEGMENT_COUNT) * lerpf(0.22, 0.62, pulse)
		var dash_end: float = minf(x + dash_length, end_x)
		var opacity: float = smoothstep(0.0, 1.0, abs(progress * 2.0 - 1.0))
		var color: Color = Color("#4cba26").lerp(Color("#b1ef69"), pulse)
		color.a = opacity

		if dash_end > x and opacity > 0.001:
			_emit_quad(mesh,
				Vector3(x, y, z + 0.003), Vector3(dash_end, y, z + 0.003),
				Vector3(dash_end, y + bar_height, z + 0.003), Vector3(x, y + bar_height, z + 0.003),
				color)

func _update_spatial_details(elapsed: float) -> void:
	_details_instance.visible = show_spatial_details
	_ribbon_instance.visible = show_spatial_details
	_indicator_instance.visible = show_spatial_details

	if not show_spatial_details:
		return

	if _number_groups.size() <= CENTER_COUNTER_INDEX:
		return

	var source: Vector3 = _number_groups[CENTER_COUNTER_INDEX].position
	var rear: Vector3 = _number_groups[_number_groups.size() - 1].position

	_detail_mesh.clear_surfaces()
	_detail_mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES, _detail_material)
	_indicator_mesh.clear_surfaces()
	_indicator_mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES, _indicator_material)

	_emit_ring_connector(_detail_mesh, source, hours_phase, HOURS_RADIUS,
		inner_hours_ring_depth + 0.018, 0.28, 0.017, Color.WHITE)
	_emit_ring_connector(_detail_mesh, source, minutes_phase, MINUTES_RADIUS,
		middle_minutes_ring_depth + 0.018, -0.34, 0.014, Color.WHITE)

	if show_second_connector:
		_emit_ring_connector(_detail_mesh, source, second_phase, SECONDS_RADIUS,
			seconds_ring_depth + 0.018, 0.12, 0.010, Color.WHITE)

	_emit_rear_dots(_detail_mesh, rear, elapsed)
	_emit_rear_reticle(_detail_mesh, rear)
	_emit_horizontal_guides(_detail_mesh, elapsed)

	_detail_mesh.surface_end()
	_indicator_mesh.surface_end()

# Экранный оптический блик, привязанный к заднему счётчику.
func _create_lens_flare() -> void:
	var layer := CanvasLayer.new()
	layer.name = "OpticalEffects"
	layer.layer = 1
	add_child(layer)

	var flare_shader := Shader.new()
	flare_shader.code = """
shader_type canvas_item;
render_mode blend_add, unshaded;

uniform vec2 flare_uv = vec2(0.5, 0.5);
uniform float aspect = 1.777778;
uniform float intensity = 0.85;
uniform float halo_strength = 0.9;
uniform float ghost_strength = 0.85;
uniform float scale_factor = 1.0;
uniform float core_definition : hint_range(0.0, 1.0) = 0.0;
uniform float core_strength = 1.0;
uniform float core_size = 1.0;
uniform float streak_strength = 1.0;
uniform float streak_length = 1.0;
uniform float streak_width = 1.0;

float soft_blob(vec2 p, float radius) {
	float q = dot(p, p) / max(radius * radius, 0.000001);
	return exp(-q * 2.0);
}

vec2 optical_distance(vec2 uv, vec2 center) {
	return (uv - center) * vec2(aspect, 1.0) / max(scale_factor, 0.01);
}

void fragment() {
	vec2 p = optical_distance(UV, flare_uv);
	vec3 result = vec3(0.0);

	result += vec3(0.12, 0.055, 0.16) * soft_blob(p, 0.720) * halo_strength * 0.43;
	result += vec3(0.28, 0.08, 0.33) * soft_blob(p, 0.415) * halo_strength * 0.70;
	result += vec3(0.18, 0.23, 0.46) * soft_blob(p, 0.170) * halo_strength * 0.52;
	float core_factor = mix(1.0, 0.68, core_definition) * core_strength;
	result += vec3(0.13, 0.30, 0.43) * soft_blob(p, 0.078 * core_size) * 0.90 * core_factor;
	result += vec3(0.54, 0.76, 0.85) * soft_blob(p, 0.023 * core_size) * 0.85 * core_factor;
	result += vec3(0.93, 1.00, 1.00) * soft_blob(p, 0.0065 * core_size) * 0.92 * core_strength;

	vec2 streak_p = p / vec2(max(streak_length, 0.01), max(streak_width, 0.01));
	float streak = soft_blob(vec2(streak_p.x * 0.10, streak_p.y * mix(3.9, 4.7, core_definition)), 0.025);
	result += vec3(0.42, 0.68, 0.78) * streak * 0.45 * streak_strength;
	float streak_halo = soft_blob(vec2(streak_p.x * 0.22, streak_p.y * 2.1), 0.065);
	result += vec3(0.11, 0.22, 0.33) * streak_halo * 0.30 * streak_strength;

	vec2 axis = vec2(0.5) - flare_uv;
	vec2 ghost1_center = flare_uv + axis * 1.35 + vec2(0.025, 0.073);
	vec2 ghost2_center = flare_uv + axis * 1.82 + vec2(-0.006, 0.030);
	vec2 g1 = optical_distance(UV, ghost1_center);
	vec2 g2 = optical_distance(UV, ghost2_center);

	float blue_ghost = soft_blob(vec2(g1.x * 1.35, g1.y * 0.58), 0.073);
	float blue_outer = soft_blob(vec2(g1.x, g1.y * 0.72), 0.125);
	result += vec3(0.025, 0.19, 0.40) * blue_ghost * ghost_strength * 0.62;
	result += vec3(0.015, 0.055, 0.18) * blue_outer * ghost_strength * 0.36;
	result += vec3(0.075, 0.23, 0.25) * soft_blob(g2, 0.025) * ghost_strength * 0.38;

	COLOR = vec4(result * intensity, 1.0);
}
"""
	_flare_material = ShaderMaterial.new()
	_flare_material.shader = flare_shader

	_create_flare_veil(layer)
	_flare_rect = ColorRect.new()
	_flare_rect.name = "LensFlare"
	_flare_rect.color = Color.WHITE
	_flare_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_flare_rect.material = _flare_material
	layer.add_child(_flare_rect)
	_flare_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

# Локальная световая вуаль снижает контраст дальних тайм-маркеров.
func _create_flare_veil(layer: CanvasLayer) -> void:
	var veil_shader := Shader.new()
	veil_shader.code = """
shader_type canvas_item;
render_mode blend_mix, unshaded;

uniform float veil_strength : hint_range(0.0, 1.0) = 0.83;
uniform vec4 veil_color : source_color = vec4(0.816, 0.886, 0.949, 1.0);

void fragment() {
	vec2 p = (UV - vec2(0.5)) * 4.0;
	float radius_squared = dot(p, p);
	float veil = exp(-2.0 * radius_squared) * (1.0 - smoothstep(1.6, 4.0, radius_squared));
	COLOR = vec4(veil_color.rgb, clamp(veil * veil_strength * veil_color.a, 0.0, 1.0));
}
"""
	_flare_veil_material = ShaderMaterial.new()
	_flare_veil_material.shader = veil_shader
	_flare_veil_rect = ColorRect.new()
	_flare_veil_rect.name = "FlareVeil"
	_flare_veil_rect.color = Color.WHITE
	_flare_veil_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_flare_veil_rect.material = _flare_veil_material
	_flare_veil_rect.visible = false
	layer.add_child(_flare_veil_rect)

func _update_lens_flare() -> void:
	if not show_lens_flare or flare_intensity <= 0.0 or _number_groups.is_empty():
		_flare_rect.visible = false
		_flare_veil_rect.visible = false
		return

	var source: Vector3 = _number_groups[_number_groups.size() - 1].global_position
	if _camera.is_position_behind(source):
		_flare_rect.visible = false
		_flare_veil_rect.visible = false
		return

	var viewport_rect: Rect2 = get_viewport().get_visible_rect()
	var viewport_size: Vector2 = viewport_rect.size
	if viewport_size.x <= 0.0 or viewport_size.y <= 0.0:
		_flare_rect.visible = false
		_flare_veil_rect.visible = false
		return

	var projected: Vector2 = _camera.unproject_position(source)
	var screen_position: Vector2 = projected - viewport_rect.position
	var protection: float = 1.0
	if _flare_safe_distance > 0.0:
		protection = smoothstep(_flare_safe_distance * 0.72, _flare_safe_distance,
			screen_position.distance_to(_flare_safe_center))
	if protection <= 0.001:
		_flare_rect.visible = false
		_flare_veil_rect.visible = false
		return
	var uv: Vector2 = screen_position / viewport_size
	_flare_rect.visible = true
	_flare_material.set_shader_parameter("flare_uv", uv)
	_flare_material.set_shader_parameter("aspect", viewport_size.x / viewport_size.y)
	_flare_material.set_shader_parameter("intensity", flare_intensity * protection)
	_flare_material.set_shader_parameter("halo_strength", halo_intensity)
	_flare_material.set_shader_parameter("ghost_strength", ghost_intensity)
	_flare_material.set_shader_parameter("scale_factor", flare_size)
	_flare_material.set_shader_parameter("core_strength", flare_core_intensity)
	_flare_material.set_shader_parameter("core_size", flare_core_size)
	_flare_material.set_shader_parameter("streak_strength", flare_streak_intensity)
	_flare_material.set_shader_parameter("streak_length", flare_streak_length)
	_flare_material.set_shader_parameter("streak_width", flare_streak_width)
	_flare_veil_rect.visible = show_flare_veil and flare_veil_intensity > 0.0
	if _flare_veil_rect.visible:
		var extent: float = maxf(1.0, flare_veil_radius * viewport_size.y * flare_size * 2.0)
		_flare_veil_rect.position = projected - viewport_rect.position - Vector2.ONE * extent
		_flare_veil_rect.size = Vector2.ONE * extent * 2.0
		_flare_veil_material.set_shader_parameter("veil_strength", flare_veil_intensity * clampf(flare_intensity / 0.46, 0.0, 1.0) * protection)
		_flare_veil_material.set_shader_parameter("veil_color", flare_veil_color)

# Масштаб 3D-буфера и ограничение внутреннего разрешения.
func _aa_quality_label() -> String:
	return AA_QUALITY_LABELS[clampi(antialiasing_quality, 0, AA_QUALITY_LABELS.size() - 1)]

func _desired_3d_scale(output_size: Vector2i) -> float:
	var quality: int = clampi(antialiasing_quality, 0, AA_QUALITY_LABELS.size() - 1)
	if quality == 0:
		return 1.0 if force_native_3d_resolution or _native_resolution_override or _benchmark_active else _original_scaling_3d_scale
	var requested_scale: float = 1.0
	if quality == 2:
		requested_scale = 1.5
	elif quality >= 3:
		requested_scale = 2.0
	if limit_supersampling_to_4k and requested_scale > 1.0:
		var maximum_scale: float = minf(float(OUTPUT_UHD.x) / float(maxi(output_size.x, 1)),
			float(OUTPUT_UHD.y) / float(maxi(output_size.y, 1)))
		requested_scale = maxf(1.0, minf(requested_scale, maximum_scale))
	return requested_scale

# Обратимая настройка свечения, читаемости и сглаживания пространственных линий.
func _apply_visual_polish() -> void:
	var viewport: Viewport = get_viewport()
	if not _polish_initialized:
		_original_msaa = viewport.msaa_3d
		_original_screen_space_aa = viewport.screen_space_aa
		_original_scaling_3d_mode = viewport.scaling_3d_mode
		_original_scaling_3d_scale = viewport.scaling_3d_scale
		_polish_initialized = true
	var ring_amount: float = ring_glow_definition if enable_visual_polish else 0.0
	var flare_amount: float = flare_core_definition if enable_visual_polish else 0.0
	var rear_amount: float = rear_marker_readability if enable_visual_polish else 0.0
	if not is_equal_approx(ring_amount, _last_ring_definition):
		for material in _glow_materials:
			material.set_shader_parameter("edge_definition", ring_amount)
		_last_ring_definition = ring_amount
	if not is_equal_approx(flare_amount, _last_flare_definition):
		_flare_material.set_shader_parameter("core_definition", flare_amount)
		_last_flare_definition = flare_amount
	if not is_equal_approx(rear_amount, _last_rear_readability):
		for i in range(_number_groups.size()):
			var rear_index: int = maxi(0, i - CENTER_COUNTER_INDEX)
			var original_intensity: float = maxf(0.35, pow(0.94, float(rear_index)))
			var lifted_intensity: float = maxf(original_intensity, maxf(0.43, pow(0.965, float(rear_index))))
			var intensity: float = lerpf(original_intensity, lifted_intensity, rear_amount)
			var base_color := Color("#d5f0f3")
			_number_groups[i].set_uniform_color(Color(base_color.r * intensity, base_color.g * intensity,
				base_color.b * intensity, 1.0))
		_last_rear_readability = rear_amount
	var target_msaa: Viewport.MSAA = _original_msaa
	var target_screen_aa: Viewport.ScreenSpaceAA = _original_screen_space_aa
	if enable_visual_polish:
		if line_msaa_mode == 1 and target_msaa < Viewport.MSAA_2X:
			target_msaa = Viewport.MSAA_2X
		elif line_msaa_mode == 2 and target_msaa < Viewport.MSAA_4X:
			target_msaa = Viewport.MSAA_4X
		if avoid_fxaa_blur:
			target_screen_aa = Viewport.SCREEN_SPACE_AA_DISABLED
	var target_scaling_mode: Viewport.Scaling3DMode = _original_scaling_3d_mode
	var target_scale: float = _desired_3d_scale(get_window().size)
	var quality: int = clampi(antialiasing_quality, 0, AA_QUALITY_LABELS.size() - 1)
	if quality > 0:
		target_scaling_mode = Viewport.SCALING_3D_MODE_BILINEAR
		target_screen_aa = Viewport.SCREEN_SPACE_AA_DISABLED
		if quality == 1 or quality == 4:
			target_msaa = Viewport.MSAA_4X
		else:
			target_msaa = Viewport.MSAA_2X
	if viewport.scaling_3d_mode != target_scaling_mode:
		if viewport.scaling_3d_scale > 1.0 and target_scaling_mode != Viewport.SCALING_3D_MODE_BILINEAR:
			viewport.scaling_3d_scale = 1.0
		viewport.scaling_3d_mode = target_scaling_mode
	if not is_equal_approx(viewport.scaling_3d_scale, target_scale):
		viewport.scaling_3d_scale = target_scale
	if viewport.msaa_3d != target_msaa:
		viewport.msaa_3d = target_msaa
	if viewport.screen_space_aa != target_screen_aa:
		viewport.screen_space_aa = target_screen_aa

# Плоскость направляющих следует за четвёртым маркером, рамка за последним.
func _update_detail_planes() -> void:
	var source: Vector3 = _number_groups[CENTER_COUNTER_INDEX].position
	var rear: Vector3 = _number_groups[_number_groups.size() - 1].position
	_guide_plane_depth = source.z - maxf(guide_plane_gap, 0.01)
	_guide_plane_scale = 1.0
	_rear_detail_scale = 1.0
	if maintain_spatial_detail_size:
		_guide_plane_scale = maxf(0.1, (_camera_orbit_radius - _guide_plane_depth) /
			(_camera_orbit_radius - REFERENCE_GUIDE_DEPTH))
		_rear_detail_scale = maxf(0.1, (_camera_orbit_radius - rear.z) /
			(_camera_orbit_radius - REFERENCE_REAR_DEPTH))
	_guide_root.position = Vector3(0.0, 0.0, _guide_plane_depth)
	_ribbon_instance.scale = Vector3(_guide_plane_scale, _guide_plane_scale, 1.0)

# Дополнительный наклон колец и направляющих без изменения камеры и ряда тайм-кодов.
func _update_geometry_perspective(yaw_amplitude: float, pitch_amplitude: float, cycle: float) -> void:
	var influence: float = maxf(geometry_perspective_multiplier - 1.0, 0.0)
	var extra_yaw: float = minf(yaw_amplitude * influence, deg_to_rad(35.0)) * sin(cycle)
	var extra_pitch: float = minf(pitch_amplitude * influence, deg_to_rad(25.0)) * sin(cycle * 2.0 + deg_to_rad(vertical_orbit_phase_degrees))
	var visual_basis: Basis = Basis(Vector3.UP, -extra_yaw) * Basis(Vector3.RIGHT, extra_pitch)
	_clock_assembly.basis = visual_basis
	_guide_root.basis = visual_basis

# Движение камеры и обновление графики.
func _process(_delta: float) -> void:
	_update_benchmark()
	_sample_time()
	_apply_fps_mode()
	_apply_visual_polish()
	_update_music()
	_second_material.set_shader_parameter("progress", second_phase)
	_minutes_material.set_shader_parameter("progress", minutes_phase)
	_hours_material.set_shader_parameter("progress", hours_phase)

	var elapsed: float = float(Time.get_ticks_msec() - _clock_start_ticks) / 1000.0
	var cycle: float = (
		TAU * elapsed / maxf(camera_cycle_seconds, 0.01)
		+ deg_to_rad(camera_start_phase_degrees)
	)
	_update_camera_distance()
	var horizontal_multiplier: float = perspective_horizontal_multiplier if enhanced_perspective else 1.0
	var vertical_multiplier: float = perspective_vertical_multiplier if enhanced_perspective else 1.0
	var viewport_size: Vector2 = get_viewport().get_visible_rect().size
	_update_composition_metrics(viewport_size)
	var composition_region: Rect2 = _clock_composition_region(viewport_size)
	if enhanced_perspective and perspective_adapt_to_aspect and viewport_size.y > 0.0:
		horizontal_multiplier *= clampf(viewport_size.x / viewport_size.y / (16.0 / 9.0), 0.40, 1.0)
	var yaw_amplitude: float = deg_to_rad(minf(horizontal_orbit_degrees * horizontal_multiplier, 75.0))
	var pitch_amplitude: float = deg_to_rad(minf(vertical_orbit_degrees * vertical_multiplier, 70.0))
	var orbit_limits: Vector4 = _reticle_orbit_limits(yaw_amplitude, pitch_amplitude, viewport_size, composition_region)
	var yaw: float = lerpf(orbit_limits.x, orbit_limits.y, 0.5 + 0.5 * sin(cycle))
	var pitch: float = lerpf(orbit_limits.z, orbit_limits.w, 0.5 + 0.5 * sin(cycle * 2.0 + deg_to_rad(vertical_orbit_phase_degrees)))
	_camera.position = _camera_orbit_radius * Vector3(
		sin(yaw) * cos(pitch), sin(pitch), cos(yaw) * cos(pitch)
	)
	_camera.look_at(global_position, Vector3.UP)

	var travel: float = counter_travel_amplitude * sin(
		TAU * elapsed / maxf(counter_travel_seconds, 0.01)
	)

	var refresh_markers: bool = _local_frame_index != _last_marker_frame or not is_equal_approx(time_marker_interval_frames, _last_marker_interval) or not is_equal_approx(time_marker_interval_frames, roundf(time_marker_interval_frames))
	for i in range(_number_groups.size()):
		var group: FixedTimeText3D = _number_groups[i]
		var depth: float = time_marker_front_depth - float(i) * time_marker_spacing + travel
		var rear_index: int = maxi(0, i - CENTER_COUNTER_INDEX)
		var counter_scale: float = pow(time_marker_rear_scale_falloff, float(rear_index))

		group.position = Vector3(0.0, 0.0, depth)
		group.scale = Vector3.ONE * counter_scale

		if refresh_markers:
			var relative_frame: float = _local_frame_position + (
				float(i - CENTER_COUNTER_INDEX) * time_marker_interval_frames
			)
			var minute_frame: int = posmod(floori(relative_frame), 60 * CLOCK_FPS)
			var counter_seconds: int = floori(float(minute_frame) / float(CLOCK_FPS))
			var counter_frames: int = posmod(minute_frame, CLOCK_FPS)
			group.set_value(":%02d:%02d" % [counter_seconds, counter_frames])

	_last_marker_frame = _local_frame_index
	_last_marker_interval = time_marker_interval_frames
	_update_detail_planes()
	_update_geometry_perspective(yaw_amplitude, pitch_amplitude, cycle)
	var easing_width: float = _base_camera_tangent * maxf(zoom_limit_easing, 0.0)
	var camera_tangent: float = _apply_safe_clock_composition(_calculate_clock_tangent(travel, easing_width), easing_width, viewport_size, composition_region)
	var requested_fov: float = rad_to_deg(2.0 * atan(camera_tangent))
	if not is_equal_approx(_camera.fov, requested_fov):
		_camera.fov = requested_fov
	_update_ring_labels()
	_update_guide_timecodes(elapsed)
	_update_ring_glow()
	_update_spatial_details(elapsed)
	_update_lens_flare()
	_update_2d_overlay(elapsed)

# Синхронизация музыки с минутами системных часов.
func _create_music_player() -> void:
	_music_player = AudioStreamPlayer.new()
	_music_player.name = "MinuteMusic"
	_music_player.volume_db = music_volume_db
	add_child(_music_player)
	var source: AudioStreamMP3 = music_stream
	if source == null and ResourceLoader.exists(music_path):
		source = ResourceLoader.load(music_path) as AudioStreamMP3
	if source == null:
		_music_status = "NO TRACK"
		if music_enabled:
			push_warning("Minute music not found: " + music_path)
		return
	var loop_stream: AudioStreamMP3 = source.duplicate() as AudioStreamMP3
	if loop_stream == null:
		_music_status = "LOAD FAILED"
		return
	loop_stream.loop = true
	loop_stream.loop_offset = 0.0
	for property in loop_stream.get_property_list():
		if property["name"] == "beat_count":
			loop_stream.set("beat_count", 0)
			break
	_music_duration = loop_stream.get_length()
	if absf(_music_duration - MUSIC_PERIOD) > 0.5:
		_music_status = "BAD LENGTH"
		push_warning("Minute music must be 60 seconds. Imported duration: %.3f s" % _music_duration)
		return
	_music_base_rate = _music_duration / MUSIC_PERIOD
	_music_player.stream = loop_stream
	_music_player.pitch_scale = _music_base_rate

func _music_target_phase() -> float:
	var source_seconds: float = Time.get_unix_time_from_system()
	if clock_time_mode == 1:
		source_seconds = _local_frame_position / float(CLOCK_FPS)
	return fposmod(source_seconds + music_latency_trim_ms * 0.001, MUSIC_PERIOD)

func _start_music_at_system_phase(now_usec: int) -> void:
	_music_audio_latency = AudioServer.get_output_latency()
	_music_player.pitch_scale = _music_base_rate
	var delay: float = AudioServer.get_time_to_next_mix() + _music_audio_latency
	var phase: float = fposmod(_music_target_phase() + delay, MUSIC_PERIOD)
	var seek_position: float = phase * _music_base_rate
	if _music_player.playing:
		_music_player.seek(seek_position)
	else:
		_music_player.play(seek_position)
	_music_filtered_error = 0.0
	_music_has_error = false
	_music_status = "SYNCING"
	_music_next_check_usec = now_usec + 1000000

func _update_music() -> void:
	if _music_player == null or _music_player.stream == null:
		return
	var allowed: bool = music_enabled and (clock_time_mode == 0 or clock_time_mode == 1 or music_during_preview)
	if not allowed:
		if _music_player.playing:
			_music_player.stop()
		_music_has_error = false
		_music_status = "OFF" if not music_enabled else "PREVIEW MUTED"
		return
	if not is_equal_approx(_music_player.volume_db, music_volume_db):
		_music_player.volume_db = music_volume_db
	var now_usec: int = Time.get_ticks_usec()
	if not _music_player.playing:
		_start_music_at_system_phase(now_usec)
		return
	if now_usec < _music_next_check_usec:
		return
	_music_next_check_usec = now_usec + MUSIC_SYNC_CHECK_USEC
	_music_audio_latency = AudioServer.get_output_latency()
	var audible_source: float = _music_player.get_playback_position() + (
		AudioServer.get_time_since_last_mix() - _music_audio_latency
	) * _music_player.pitch_scale
	var audible_phase: float = fposmod(audible_source / _music_base_rate, MUSIC_PERIOD)
	var error: float = wrapf(_music_target_phase() - audible_phase, -MUSIC_PERIOD * 0.5, MUSIC_PERIOD * 0.5)
	if absf(error) > MUSIC_RESYNC_THRESHOLD:
		_start_music_at_system_phase(now_usec)
		return
	_music_filtered_error = lerpf(_music_filtered_error, error, 0.25) if _music_has_error else error
	_music_error_seconds = _music_filtered_error
	_music_has_error = true
	_music_status = "SYNC"
	var correction: float = clampf(_music_filtered_error * 0.08, -MUSIC_MAX_RATE_CORRECTION, MUSIC_MAX_RATE_CORRECTION)
	_music_player.pitch_scale = _music_base_rate * (1.0 + correction)

# Управление частотой кадров, полноэкранным выводом и диагностикой.
func _apply_fps_mode() -> void:
	if _fps_mode_initialized and _fps_mode_applied == unlock_fps:
		return
	var window_id: int = get_window().get_window_id()
	if not _fps_mode_initialized:
		_saved_vsync_mode = DisplayServer.window_get_vsync_mode(window_id)
		_fps_mode_initialized = true
	_fps_mode_applied = unlock_fps
	Engine.max_fps = 0 if unlock_fps else CLOCK_FPS
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED if unlock_fps else _saved_vsync_mode, window_id)

func _configure_standalone() -> void:
	if force_native_3d_resolution:
		get_viewport().scaling_3d_scale = 1.0
	_apply_fps_mode()
	if enforce_minimum_window_size:
		get_window().min_size = OUTPUT_HD
	if lock_16_9_output:
		_configure_aspect_lock()
	if startup_resolution > 0:
		var presets: Array[Vector2i] = [OUTPUT_HD, OUTPUT_FHD, OUTPUT_QHD, OUTPUT_UHD]
		call_deferred("_set_output_resolution", presets[clampi(startup_resolution - 1, 0, presets.size() - 1)])
	if start_fullscreen:
		call_deferred("_set_fullscreen", true)

# Масштабирование без растяжения изображения и контроль размера окна.
func _configure_aspect_lock() -> void:
	var window: Window = get_window()
	window.content_scale_size = OUTPUT_FHD
	window.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	window.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP
	window.content_scale_factor = 1.0

func _center_output_window(window: Window, target: Vector2i) -> void:
	var screen: int = window.current_screen
	var screen_size: Vector2i = DisplayServer.screen_get_size(screen)
	var screen_position: Vector2i = DisplayServer.screen_get_position(screen)
	var offset := Vector2i(maxi(0, floori(float(screen_size.x - target.x) * 0.5)),
		maxi(0, floori(float(screen_size.y - target.y) * 0.5)))
	window.position = screen_position + offset

func _set_output_resolution(target: Vector2i) -> void:
	var window: Window = get_window()
	if window.mode != Window.MODE_WINDOWED:
		print("Resolution presets require windowed mode. Exit fullscreen or restore the window first.")
		return
	if lock_16_9_output:
		_configure_aspect_lock()
	else:
		window.content_scale_mode = Window.CONTENT_SCALE_MODE_DISABLED
		window.content_scale_factor = 1.0
	_native_resolution_override = true
	window.size = target
	_center_output_window(window, target)
	_apply_visual_polish()
	print("Requested output resolution: %d x %d. F3 displays the actual window and viewport sizes." % [target.x, target.y])

# Серия замеров кадров в полном цикле движения камеры.
func _start_resolution_benchmark() -> void:
	var window: Window = get_window()
	if window.mode != Window.MODE_WINDOWED or window.is_embedded():
		_benchmark_status = "BENCH: use a separate normal window"
		print("Benchmark requires a separate, non-maximized, windowed game. Disable editor embedding.")
		return
	_benchmark_saved = {
		"size": window.size,
		"position": window.position,
		"borderless": window.borderless,
		"unresizable": window.unresizable,
		"content_scale_mode": window.content_scale_mode,
		"content_scale_aspect": window.content_scale_aspect,
		"content_scale_size": window.content_scale_size,
		"content_scale_factor": window.content_scale_factor,
		"scale_3d": get_viewport().scaling_3d_scale,
		"scale_3d_mode": get_viewport().scaling_3d_mode,
		"unlocked": unlock_fps,
		"diagnostics": show_fps_counter
	}
	_benchmark_cases.clear()
	_benchmark_cases.append({"size": OUTPUT_HD, "unlocked": true})
	_benchmark_cases.append({"size": OUTPUT_FHD, "unlocked": true})
	if benchmark_include_capped:
		_benchmark_cases.append({"size": OUTPUT_HD, "unlocked": false})
		_benchmark_cases.append({"size": OUTPUT_FHD, "unlocked": false})
	_benchmark_results.clear()
	_benchmark_duration = benchmark_duration_seconds if benchmark_duration_seconds > 0.0 else maxf(camera_cycle_seconds, 2.0)
	_benchmark_duration = maxf(_benchmark_duration, 1.0)
	_benchmark_index = -1
	_benchmark_active = true
	show_fps_counter = true
	window.borderless = true
	window.unresizable = false
	window.content_scale_mode = Window.CONTENT_SCALE_MODE_DISABLED
	window.content_scale_factor = 1.0
	_apply_visual_polish()
	print("Starting %d benchmark passes of %.1f seconds (plus warmup). F9 or Esc cancels." % [_benchmark_cases.size(), _benchmark_duration])
	_start_next_benchmark_case()

func _benchmark_case_title() -> String:
	var case_data: Dictionary = _benchmark_cases[_benchmark_index]
	var target: Vector2i = case_data["size"]
	return "%d x %d %s" % [target.x, target.y, "UNLOCKED" if case_data["unlocked"] else "CAP 60"]

func _start_next_benchmark_case() -> void:
	_benchmark_index += 1
	if _benchmark_index >= _benchmark_cases.size():
		_finish_resolution_benchmark(false)
		return
	var case_data: Dictionary = _benchmark_cases[_benchmark_index]
	var target: Vector2i = case_data["size"]
	var window: Window = get_window()
	var screen_size: Vector2i = DisplayServer.screen_get_size(window.current_screen)
	if target.x > screen_size.x or target.y > screen_size.y:
		_record_benchmark_skip("screen_too_small")
		_start_next_benchmark_case()
		return
	unlock_fps = bool(case_data["unlocked"])
	_apply_fps_mode()
	window.size = target
	_center_output_window(window, target)
	_apply_visual_polish()
	_benchmark_samples.clear()
	_benchmark_sum_ms = 0.0
	_benchmark_sample_start = 0
	_benchmark_last_frame = 0
	_benchmark_focus_lost = false
	_benchmark_next_hud = 0
	_benchmark_warmup_until = Time.get_ticks_usec() + roundi(maxf(benchmark_warmup_seconds, 1.0) * 1000000.0)
	_benchmark_status = "BENCH %d/%d | %s | WARMUP" % [_benchmark_index + 1, _benchmark_cases.size(), _benchmark_case_title()]
	print(_benchmark_status)

func _benchmark_case_details() -> Dictionary:
	var case_data: Dictionary = _benchmark_cases[_benchmark_index]
	var target: Vector2i = case_data["size"]
	var window: Window = get_window()
	var actual: Vector2i = window.size
	var viewport_size := Vector2i(get_viewport().get_visible_rect().size.round())
	return {
		"requested_width": target.x,
		"requested_height": target.y,
		"window_width": actual.x,
		"window_height": actual.y,
		"viewport_width": viewport_size.x,
		"viewport_height": viewport_size.y,
		"render_scale_3d": get_viewport().scaling_3d_scale,
		"render_scale_mode_3d": int(get_viewport().scaling_3d_mode),
		"antialiasing_quality": _aa_quality_label(),
		"estimated_internal_3d_width": roundi(float(viewport_size.x) * get_viewport().scaling_3d_scale),
		"estimated_internal_3d_height": roundi(float(viewport_size.y) * get_viewport().scaling_3d_scale),
		"visual_polish_enabled": enable_visual_polish,
		"msaa_3d_mode": int(get_viewport().msaa_3d),
		"screen_space_aa_mode": int(get_viewport().screen_space_aa),
		"requested_unlocked": bool(case_data["unlocked"]),
		"actual_fps_cap": Engine.max_fps,
		"vsync_mode": int(DisplayServer.window_get_vsync_mode(window.get_window_id()))
	}

func _record_benchmark_skip(reason: String) -> void:
	var result: Dictionary = _benchmark_case_details()
	result["status"] = reason
	_benchmark_results.append(result)
	print("Skipped %s: %s" % [_benchmark_case_title(), reason])

func _native_benchmark_size_matches(target: Vector2i) -> bool:
	var window: Window = get_window()
	var viewport_size := Vector2i(get_viewport().get_visible_rect().size.round())
	var scale_matches: bool = is_equal_approx(get_viewport().scaling_3d_scale, _desired_3d_scale(target))
	var mode_matches: bool = antialiasing_quality == 0 or get_viewport().scaling_3d_mode == Viewport.SCALING_3D_MODE_BILINEAR
	return window.mode == Window.MODE_WINDOWED and window.size == target and viewport_size == target and window.content_scale_mode == Window.CONTENT_SCALE_MODE_DISABLED and scale_matches and mode_matches

func _update_benchmark() -> void:
	if not _benchmark_active:
		return
	var now_usec: int = Time.get_ticks_usec()
	if now_usec < _benchmark_warmup_until:
		return
	var case_data: Dictionary = _benchmark_cases[_benchmark_index]
	var target: Vector2i = case_data["size"]
	if not _native_benchmark_size_matches(target):
		_record_benchmark_skip("resolution_mismatch")
		_start_next_benchmark_case()
		return
	if _benchmark_sample_start == 0:
		_benchmark_sample_start = now_usec
		_benchmark_last_frame = now_usec
		_benchmark_next_hud = now_usec
		return
	var frame_ms: float = float(now_usec - _benchmark_last_frame) * 0.001
	_benchmark_last_frame = now_usec
	if frame_ms > 0.0:
		_benchmark_samples.append(frame_ms)
		_benchmark_sum_ms += frame_ms
	if not get_window().has_focus():
		_benchmark_focus_lost = true
	var sample_elapsed: float = float(now_usec - _benchmark_sample_start) / 1000000.0
	if now_usec >= _benchmark_next_hud:
		var average_fps: float = float(_benchmark_samples.size()) * 1000.0 / maxf(_benchmark_sum_ms, 0.001)
		_benchmark_status = "BENCH %d/%d | %s | %.1f/%.1f s | %.1f AVG FPS" % [
			_benchmark_index + 1, _benchmark_cases.size(), _benchmark_case_title(), sample_elapsed, _benchmark_duration, average_fps
		]
		_benchmark_next_hud = now_usec + 500000
	if sample_elapsed >= _benchmark_duration:
		_record_benchmark_result(sample_elapsed)
		_start_next_benchmark_case()

func _record_benchmark_result(sample_elapsed: float) -> void:
	var result: Dictionary = _benchmark_case_details()
	var count: int = _benchmark_samples.size()
	if count == 0:
		result["status"] = "no_samples"
		_benchmark_results.append(result)
		return
	_benchmark_samples.sort()
	var slow_count: int = maxi(1, ceili(float(count) * 0.01))
	var slow_sum: float = 0.0
	for i in range(count - slow_count, count):
		slow_sum += _benchmark_samples[i]
	var over_budget: int = 0
	var over_tolerance: int = 0
	var over_double_budget: int = 0
	var budget_ms: float = 1000.0 / float(CLOCK_FPS)
	for frame_ms in _benchmark_samples:
		if frame_ms > budget_ms:
			over_budget += 1
		if frame_ms > budget_ms * 1.1:
			over_tolerance += 1
		if frame_ms > budget_ms * 2.0:
			over_double_budget += 1
	var p99_index: int = clampi(ceili(float(count) * 0.99) - 1, 0, count - 1)
	result["status"] = "focus_lost" if _benchmark_focus_lost else "ok"
	result["duration_seconds"] = sample_elapsed
	result["sample_count"] = count
	result["average_fps"] = float(count) * 1000.0 / _benchmark_sum_ms
	result["one_percent_low_fps"] = float(slow_count) * 1000.0 / slow_sum
	result["p99_frame_ms"] = _benchmark_samples[p99_index]
	result["worst_frame_ms"] = _benchmark_samples[count - 1]
	result["frames_over_16_67_ms"] = over_budget
	result["frames_over_18_33_ms"] = over_tolerance
	result["frames_over_33_33_ms"] = over_double_budget
	result["percent_over_18_33_ms"] = float(over_tolerance) * 100.0 / float(count)
	_benchmark_results.append(result)
	print("%s: %.1f AVG FPS, %.1f 1%% LOW, %.2f ms P99, %.2f ms worst, %s" % [
		_benchmark_case_title(), result["average_fps"], result["one_percent_low_fps"],
		result["p99_frame_ms"], result["worst_frame_ms"], result["status"]
	])

# Сохранение отчёта и восстановление исходных параметров окна.
func _finish_resolution_benchmark(cancelled: bool) -> void:
	_benchmark_active = false
	var window: Window = get_window()
	window.content_scale_size = _benchmark_saved["content_scale_size"]
	window.content_scale_mode = _benchmark_saved["content_scale_mode"]
	window.content_scale_aspect = _benchmark_saved["content_scale_aspect"]
	window.content_scale_factor = _benchmark_saved["content_scale_factor"]
	if get_viewport().scaling_3d_mode != _benchmark_saved["scale_3d_mode"]:
		get_viewport().scaling_3d_scale = 1.0
		get_viewport().scaling_3d_mode = _benchmark_saved["scale_3d_mode"]
	get_viewport().scaling_3d_scale = float(_benchmark_saved["scale_3d"])
	window.borderless = bool(_benchmark_saved["borderless"])
	window.unresizable = false
	window.size = _benchmark_saved["size"]
	window.position = _benchmark_saved["position"]
	window.unresizable = bool(_benchmark_saved["unresizable"])
	unlock_fps = bool(_benchmark_saved["unlocked"])
	_apply_fps_mode()
	show_fps_counter = bool(_benchmark_saved["diagnostics"])
	_apply_visual_polish()
	var timestamp: String = Time.get_datetime_string_from_system()
	var report: Dictionary = {
		"timestamp_local": timestamp,
		"cancelled": cancelled,
		"sample_target_seconds_per_pass": _benchmark_duration,
		"warmup_seconds": benchmark_warmup_seconds,
		"camera_cycle_seconds": camera_cycle_seconds,
		"renderer": str(ProjectSettings.get_setting("rendering/renderer/rendering_method", "unknown")),
		"godot_version": str(Engine.get_version_info().get("string", "")),
		"music_enabled": music_enabled,
		"clock_time_mode": clock_time_mode,
		"results": _benchmark_results
	}
	var report_path: String = "user://clock_benchmark_" + timestamp.replace(":", "-") + ".json"
	var file: FileAccess = FileAccess.open(report_path, FileAccess.WRITE)
	if file == null:
		_benchmark_status = "BENCH: could not save report"
		push_warning("Benchmark report could not be saved: %s" % str(FileAccess.get_open_error()))
		print(JSON.stringify(report, "\t"))
		return
	file.store_string(JSON.stringify(report, "\t"))
	file.flush()
	var write_error: Error = file.get_error()
	file.close()
	if write_error != OK:
		_benchmark_status = "BENCH: report write failed"
		push_warning("Benchmark report write failed: %s" % str(write_error))
		print(JSON.stringify(report, "\t"))
		return
	_benchmark_status = "BENCH CANCELLED | REPORT SAVED" if cancelled else "BENCH COMPLETE | REPORT SAVED"
	print(_benchmark_status + ": " + ProjectSettings.globalize_path(report_path))

func _is_fullscreen(window: Window) -> bool:
	return window.mode == Window.MODE_FULLSCREEN or window.mode == Window.MODE_EXCLUSIVE_FULLSCREEN

func _set_fullscreen(enabled: bool) -> void:
	var window: Window = get_window()
	if enabled:
		if not _is_fullscreen(window):
			_saved_window_mode = window.mode
			window.mode = Window.MODE_FULLSCREEN
		if hide_cursor_in_fullscreen and not _cursor_hidden_by_clock:
			_saved_mouse_mode = Input.mouse_mode
			Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
			_cursor_hidden_by_clock = true
	else:
		if _is_fullscreen(window):
			window.mode = _saved_window_mode
		if _cursor_hidden_by_clock:
			Input.mouse_mode = _saved_mouse_mode
			_cursor_hidden_by_clock = false

# Меню выбора источника времени и начального тайм-кода.
func _create_time_menu() -> void:
	var layer := CanvasLayer.new()
	layer.name = "TimeSettings"
	layer.layer = 10
	add_child(layer)

	_time_menu = Control.new()
	_time_menu.name = "TimeMenu"
	layer.add_child(_time_menu)
	_time_menu.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_time_menu.mouse_filter = Control.MOUSE_FILTER_STOP

	var shade := ColorRect.new()
	shade.color = Color(0.0, 0.025, 0.023, 0.75)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	_time_menu.add_child(shade)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var center := CenterContainer.new()
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_time_menu.add_child(center)
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(340.0, 0.0)
	center.add_child(panel)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#102824")
	panel_style.border_color = Color("#478a77")
	panel_style.set_border_width_all(1)
	panel_style.set_corner_radius_all(8)
	panel.add_theme_stylebox_override("panel", panel_style)

	var margin := MarginContainer.new()
	for side in ["left", "top", "right", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 22)
	panel.add_child(margin)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	margin.add_child(content)

	var heading := Label.new()
	heading.text = "Время"
	heading.add_theme_font_size_override("font_size", 22)
	content.add_child(heading)

	var hint := Label.new()
	hint.text = "Введите время (чч:мм:сс/чч:мм:сс:мс)"
	hint.modulate = Color("#aecac5")
	content.add_child(hint)

	_time_menu_input = LineEdit.new()
	_time_menu_input.placeholder_text = "12:34:56:00"
	_time_menu_input.max_length = 11
	_time_menu_input.alignment = HORIZONTAL_ALIGNMENT_CENTER
	_time_menu_input.add_theme_font_size_override("font_size", 26)
	_time_menu_input.text_submitted.connect(_on_time_menu_submitted)
	content.add_child(_time_menu_input)

	_time_menu_error = Label.new()
	_time_menu_error.text = ""
	_time_menu_error.modulate = Color("#ffb0a1")
	_time_menu_error.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_time_menu_error.custom_minimum_size = Vector2(0.0, 22.0)
	content.add_child(_time_menu_error)

	var start_button := Button.new()
	start_button.text = "Применить время"
	start_button.pressed.connect(_apply_time_menu.bind(1))
	content.add_child(start_button)

	var system_button := Button.new()
	system_button.text = "Системное время"
	system_button.pressed.connect(_use_system_time)
	content.add_child(system_button)

	#var fixed_button := Button.new()
	#fixed_button.text = "Freeze at entered time"
	#fixed_button.pressed.connect(_apply_time_menu.bind(2))
	#content.add_child(fixed_button)

	var cancel_button := Button.new()
	cancel_button.text = "Отмена"
	cancel_button.pressed.connect(_close_time_menu)
	content.add_child(cancel_button)

	_time_menu.hide()

func _open_time_menu() -> void:
	_sample_time()
	_time_menu_input.text = full_time()
	_time_menu_error.text = ""
	_time_menu_previous_mouse_mode = Input.mouse_mode
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_time_menu.show()
	_time_menu_input.grab_focus()
	_time_menu_input.select_all()

func _close_time_menu() -> void:
	if not _time_menu.visible:
		return
	_time_menu_input.release_focus()
	_time_menu.hide()
	Input.mouse_mode = _time_menu_previous_mouse_mode

func _on_time_menu_submitted(_value: String) -> void:
	_apply_time_menu(1)

func _apply_time_menu(mode: int) -> void:
	var parts: PackedStringArray = _time_menu_input.text.strip_edges().split(":")
	if parts.size() != 3 and parts.size() != 4:
		_time_menu_error.text = "Нужно чч:мм:сс или чч:мм:сс:мс."
		return
	for part in parts:
		if part.length() != 2 or not part.is_valid_int() or not "0123456789".contains(part.substr(0, 1)) or not "0123456789".contains(part.substr(1, 1)):
			_time_menu_error.text = "В каждое поле нужны 2 цифры."
			return
	var new_hour: int = int(parts[0])
	var new_minute: int = int(parts[1])
	var new_second: int = int(parts[2])
	var new_frame: int = int(parts[3]) if parts.size() == 4 else 0
	if new_hour > 23 or new_minute > 59 or new_second > 59 or new_frame >= CLOCK_FPS:
		_time_menu_error.text = "Неправильный формат"
		return
	preview_hour = new_hour
	preview_minute = new_minute
	preview_second = new_second
	preview_frame = new_frame
	clock_time_mode = mode
	_preview_last_mode = -1
	_sample_time()
	_music_next_check_usec = 0
	_close_time_menu()

func _use_system_time() -> void:
	clock_time_mode = 0
	_sample_time()
	_music_next_check_usec = 0
	_close_time_menu()

func _input(event: InputEvent) -> void:
	if _time_menu == null or not (event is InputEventKey):
		return
	var key_event := event as InputEventKey
	if not key_event.pressed:
		return
	var is_time_key: bool = key_event.keycode == KEY_T or key_event.physical_keycode == KEY_T
	if _time_menu.visible and (is_time_key or key_event.keycode == KEY_ESCAPE):
		if not key_event.echo:
			_close_time_menu()
		get_viewport().set_input_as_handled()
		return
	if enable_keyboard_controls and not _benchmark_active and is_time_key:
		if not key_event.echo:
			_open_time_menu()
		get_viewport().set_input_as_handled()

func _unhandled_key_input(event: InputEvent) -> void:
	if _time_menu != null and _time_menu.visible:
		return
	if not enable_keyboard_controls or not (event is InputEventKey):
		return
	var key_event: InputEventKey = event as InputEventKey
	if not key_event.pressed or key_event.echo:
		return
	if _benchmark_active:
		if key_event.keycode == KEY_F9 or key_event.keycode == KEY_ESCAPE:
			_finish_resolution_benchmark(true)
		get_viewport().set_input_as_handled()
		return
	match key_event.keycode:
		KEY_F11:
			_set_fullscreen(not _is_fullscreen(get_window()))
		KEY_ESCAPE:
			if not _is_fullscreen(get_window()):
				return
			_set_fullscreen(false)
		#KEY_F2:
			#enable_visual_polish = not enable_visual_polish
			#_apply_visual_polish()
			#print("Visual polish: " + ("ON" if enable_visual_polish else "OFF"))
		KEY_F3:
			show_fps_counter = not show_fps_counter
		KEY_F4:
			unlock_fps = not unlock_fps
			_apply_fps_mode()
		#KEY_F6:
			#_set_output_resolution(OUTPUT_HD)
		#KEY_F7:
			#_set_output_resolution(OUTPUT_FHD)
		#KEY_F9:
			#_start_resolution_benchmark()
		#KEY_F10:
			#antialiasing_quality = posmod(antialiasing_quality + 1, AA_QUALITY_LABELS.size())
			#_apply_visual_polish()
			#print("3D antialiasing: %s | render scale %.2fx" % [_aa_quality_label(), get_viewport().scaling_3d_scale])
		KEY_M:
			music_enabled = not music_enabled
		_:
			return
	get_viewport().set_input_as_handled()

# Синхронизированная экранная графика поверх оптических эффектов.
func _create_2d_overlay() -> void:
	var layer := CanvasLayer.new()
	layer.name = "ScreenGraphics"
	layer.layer = 2
	add_child(layer)

	_overlay = BroadcastOverlay.new()
	_overlay.name = "BroadcastOverlay"
	_overlay.clock_font = clock_font if clock_font != null else ThemeDB.fallback_font
	layer.add_child(_overlay)
	_directory_overlay = DirectoryListingOverlay.new()
	_directory_overlay.name = "VerticalDirectory"
	_directory_overlay.directory_font = _overlay.clock_font
	_overlay.add_child(_directory_overlay)
	_build_directory_schedule()

# Расписание каталогов привязано к 60-кадровому тайм-коду текущей минуты.
func _build_directory_schedule() -> void:
	_directory_schedule.resize(CLOCK_FPS * 60)
	_directory_schedule.fill(-1)
	var cursor: int = DIRECTORY_TEXT_START_FRAME
	for index in range(DIRECTORY_PATHS.size()):
		var duration: int = DIRECTORY_HOLD_FRAMES[index]
		var end_frame: int = mini(cursor + duration, _directory_schedule.size())
		for frame_index in range(cursor, end_frame):
			_directory_schedule[frame_index] = index
		cursor += duration + int(DIRECTORY_BLANK_AFTER.get(index, 0))

func _directory_text_at_frame(minute_frame: int) -> String:
	if minute_frame < DIRECTORY_TEXT_START_FRAME or minute_frame >= _directory_schedule.size():
		return ""
	if use_custom_directory_entries and not overlay_directory_entries.is_empty():
		var index: int = floori(float(minute_frame - DIRECTORY_TEXT_START_FRAME) * float(directory_changes_per_second) / float(CLOCK_FPS))
		return overlay_directory_entries[posmod(index, overlay_directory_entries.size())]
	var selected: int = _directory_schedule[minute_frame]
	return DIRECTORY_PATHS[selected] if selected >= 0 else ""

func _update_2d_overlay(elapsed: float) -> void:
	_overlay.visible = show_2d_overlay

	if not show_2d_overlay:
		return

	_overlay.clock_x = overlay_clock_x
	_overlay.clock_y = overlay_clock_y
	_overlay.radius_fraction = overlay_clock_radius
	_overlay.ticker_speed = overlay_timecode_speed
	var minute_frame: int = posmod(_local_frame_index, CLOCK_FPS * 60)
	_directory_overlay.update_listing(get_viewport().get_visible_rect().size,
		overlay_clock_x, overlay_clock_y, overlay_clock_radius,
		_directory_text_at_frame(minute_frame), minute_frame >= DIRECTORY_SQUARE_START_FRAME)
	_overlay.bottom_indicator_segments = bottom_indicator_segments
	_overlay.bottom_indicator_pass_seconds = bottom_indicator_pass_seconds
	_overlay.bottom_indicator_pause_seconds = bottom_indicator_pause_seconds
	_overlay.minute_phase = minutes_phase
	_overlay.hour_phase = hours_phase
	_overlay.second_phase = second_phase
	_overlay.clock_text = "%02d:%02d:%02d" % [hours, minutes, seconds]
	_overlay.timecode_text = full_time()
	_overlay.elapsed = elapsed
	_overlay.show_rail_accents = show_rail_accents
	_overlay.rail_accent_opacity = rail_accent_opacity
	_overlay.show_perspective_limits = show_perspective_limits
	if show_perspective_limits:
		_overlay.reticle_limit_region = _reticle_screen_region(get_viewport().get_visible_rect().size)
		_overlay.flare_clearance_center = _flare_safe_center
		_overlay.flare_clearance_radius = _flare_safe_distance
	_overlay.show_branding = show_branding
	_overlay.station_logo = station_logo
	_overlay.logo_anchor = logo_anchor
	_overlay.logo_max_size_at_720p = logo_max_size_at_720p
	_overlay.logo_opacity = logo_opacity
	_overlay.station_caption = station_caption
	_overlay.caption_anchor = caption_anchor
	_overlay.caption_size_at_720p = caption_size_at_720p
	_overlay.caption_color = caption_color
	_overlay.caption_repeat_seconds = caption_repeat_seconds
	_overlay.caption_visible_seconds = caption_visible_seconds
	_overlay.show_fps_counter = show_fps_counter
	if show_fps_counter:
		_overlay.fps = Engine.get_frames_per_second()
		_overlay.time_mode_label = ["ЛАЙВ", "ПРЕВЬЮ", "ФИКС"][clampi(clock_time_mode, 0, 2)]
		_overlay.fps_mode_label = "НЕОГРАНИЧЕННО" if unlock_fps else "ЛИМИТ 60"
		var window_size: Vector2i = get_window().size
		var viewport_size := Vector2i(get_viewport().get_visible_rect().size.round())
		var msaa_labels: Array[String] = ["ВЫКЛ", "2X", "4X", "8X"]
		var msaa_label: String = msaa_labels[clampi(int(get_viewport().msaa_3d), 0, msaa_labels.size() - 1)]
		_overlay.resolution_label = "%d x %d ОКНО | %d x %d ПОРТ | 3D %.2fx | СГЛАЖИВАНИЕ %s | %s | ЭФФЕКТЫ %s" % [
			window_size.x, window_size.y, viewport_size.x, viewport_size.y, get_viewport().scaling_3d_scale,
			msaa_label, _aa_quality_label(), "ВКЛ" if enable_visual_polish else "ВЫКЛ"
		]
		_overlay.benchmark_label = _benchmark_status
		_overlay.music_status_label = "ЗВУК " + _music_status
		if _music_has_error:
			_overlay.music_status_label += " %s%.0f ms" % ["+" if _music_error_seconds >= 0.0 else "", _music_error_seconds * 1000.0]
	_overlay.queue_redraw()

# Независимый слой масштабируемых двумерных элементов.
class BroadcastOverlay:
	extends Node2D

	var clock_font: Font
	var clock_x: float = 0.82
	var clock_y: float = 0.78
	var radius_fraction: float = 0.112
	var ticker_speed: float = 52.0
	var bottom_indicator_segments: int = 20
	var bottom_indicator_pass_seconds: float = 4.5
	var bottom_indicator_pause_seconds: float = 2.0
	var _bottom_indicator_cycle: int = -1
	var _bottom_indicator_gradient_mode: int = 0
	var minute_phase: float = 0.0
	var hour_phase: float = 0.0
	var second_phase: float = 0.0
	var clock_text: String = "00:00:00"
	var timecode_text: String = "00:00:00:00"
	var elapsed: float = 0.0
	var show_rail_accents: bool = true
	var rail_accent_opacity: float = 0.32
	var show_perspective_limits: bool = false
	var reticle_limit_region: Rect2 = Rect2()
	var flare_clearance_center: Vector2 = Vector2.ZERO
	var flare_clearance_radius: float = 0.0
	var show_branding: bool = true
	var station_logo: Texture2D
	var logo_anchor: Vector2 = Vector2(0.07, 0.075)
	var logo_max_size_at_720p: Vector2 = Vector2(180.0, 36.0)
	var logo_opacity: float = 0.90
	var station_caption: String = ""
	var caption_anchor: Vector2 = Vector2(0.5, 0.91)
	var caption_size_at_720p: int = 20
	var caption_color: Color = Color("#d5e5e2")
	var caption_repeat_seconds: float = 0.0
	var caption_visible_seconds: float = 8.0
	var show_fps_counter: bool = false
	var fps: float = 0.0
	var time_mode_label: String = "LIVE"
	var fps_mode_label: String = "CAP 60"
	var music_status_label: String = "AUDIO OFF"
	var resolution_label: String = ""
	var benchmark_label: String = ""
	var _glyph_width_cache: Dictionary = {}
	var _digit_width_cache: Dictionary = {}

	func _draw() -> void:
		var viewport_size: Vector2 = get_viewport_rect().size

		if viewport_size.x <= 0.0 or viewport_size.y <= 0.0:
			return

		var unit: float = viewport_size.y / 720.0
		var clock_center := Vector2(viewport_size.x * clock_x, viewport_size.y * clock_y)
		var radius: float = viewport_size.y * radius_fraction
		var plate: Rect2 = _clock_plate(clock_center, radius, unit)

		_draw_vertical_rail(viewport_size, clock_center.x, unit)
		_draw_horizontal_rail(viewport_size, clock_center, radius, plate, unit)
		_draw_small_clock(clock_center, radius, plate, unit)
		_draw_bottom_indicator(viewport_size, unit)
		if show_branding:
			_draw_branding(viewport_size, unit)
		if show_perspective_limits:
			_draw_perspective_limits(unit)
		if show_fps_counter:
			_draw_performance(viewport_size, unit)

	# Временная разметка для настройки амплитуды перспективы.
	func _draw_perspective_limits(unit: float) -> void:
		if reticle_limit_region.size.x > 0.0 and reticle_limit_region.size.y > 0.0:
			draw_rect(reticle_limit_region, Color(0.35, 0.80, 1.0, 0.70), false, maxf(1.0, unit))
		if flare_clearance_radius > 0.0:
			draw_arc(flare_clearance_center, flare_clearance_radius, 0.0, TAU, 128,
				Color(1.0, 0.66, 0.25, 0.60), maxf(1.0, unit), true)

	# Две вертикальные лаймовые линии и одна сменяющаяся строка.
	func _draw_vertical_rail(viewport_size: Vector2, x: float, unit: float) -> void:
		var h: float = viewport_size.y

		draw_rect(Rect2(x - 13.0 * unit, 0.0, 26.0 * unit, h),
			Color(0.10, 0.35, 0.05, 0.07))
		draw_rect(Rect2(x - 7.0 * unit, 0.0, 14.0 * unit, h),
			Color(0.10, 0.56, 0.12, 0.17))
		draw_rect(Rect2(x - 4.4 * unit, 0.0, 8.8 * unit, h),
			Color(0.13, 0.52, 0.17, 0.65))
		draw_rect(Rect2(x - 3.9 * unit, 0.0, 2.30 * unit, h),
			Color(0.66, 0.91, 0.27, 0.94))
		draw_rect(Rect2(x + 1.1 * unit, 0.0, 2.20 * unit, h),
			Color(0.39, 0.94, 0.29, 0.88))

	# Единые метрики цифр для всех двумерных надписей.
	func _glyph_width(font: Font, character: String, font_size: int) -> float:
		var key: String = "%d/%d/%s" % [font.get_instance_id(), font_size, character]
		if not _glyph_width_cache.has(key):
			_glyph_width_cache[key] = font.get_string_size(
				character, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x
		return float(_glyph_width_cache[key])

	func _digit_width(font: Font, font_size: int) -> float:
		var key: String = "%d/%d" % [font.get_instance_id(), font_size]
		if not _digit_width_cache.has(key):
			var width: float = 0.0
			for digit in range(10):
				width = maxf(width, _glyph_width(font, str(digit), font_size))
			_digit_width_cache[key] = width
		return float(_digit_width_cache[key])

	func _cell_width(font: Font, character: String, font_size: int) -> float:
		return _digit_width(font, font_size) if "0123456789".contains(character) else _glyph_width(font, character, font_size)

	func _fixed_text_width(font: Font, value: String, font_size: int) -> float:
		var width: float = 0.0
		for i in range(value.length()):
			width += _cell_width(font, value.substr(i, 1), font_size)
		return width

	func _draw_fixed_text(font: Font, origin: Vector2, value: String, font_size: int,
		color: Color, uniform_width: float = 0.0) -> void:
		var x: float = origin.x
		for i in range(value.length()):
			var character: String = value.substr(i, 1)
			var glyph_width: float = _glyph_width(font, character, font_size)
			var cell_width: float = uniform_width if uniform_width > 0.0 else _cell_width(font, character, font_size)
			draw_string(font, Vector2(x + (cell_width - glyph_width) * 0.5, origin.y),
				character, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size, color)
			x += cell_width

	func _clock_plate(center: Vector2, radius: float, unit: float) -> Rect2:
		var font_size: int = maxi(12, roundi(25.0 * unit))
		var text_width: float = _fixed_text_width(clock_font, "00:00:00", font_size) if clock_font != null else 0.0
		var text_height: float = clock_font.get_height(font_size) if clock_font != null else 0.0
		var plate_width: float = maxf(radius * 2.12, text_width + 30.0 * unit)
		var plate_height: float = maxf(27.0 * unit, text_height + 3.0 * unit)
		return Rect2(center - Vector2(plate_width, plate_height) * 0.5,
			Vector2(plate_width, plate_height))

	func _draw_horizontal_rail(viewport_size: Vector2, center: Vector2,
		radius: float, plate: Rect2, unit: float) -> void:
		var w: float = viewport_size.x
		var left_y: float = plate.position.y + plate.size.y * 0.21
		var right_y: float = plate.end.y - plate.size.y * 0.21
		var line_color := Color(0.66, 0.77, 0.75, 0.66)
		var width: float = maxf(0.8, 0.9 * unit)

		draw_line(Vector2(0.0, left_y),
			Vector2(plate.position.x, left_y), line_color, width, true)
		draw_line(Vector2(plate.end.x, right_y),
			Vector2(w, right_y), line_color, width, true)

		var strip_width: float = radius * 0.47
		if show_rail_accents:
			_draw_rail_accents(w, plate, left_y, right_y, unit, strip_width)
		var left_strip_end: float = plate.position.x
		var right_strip_start: float = plate.end.x

		_draw_lime_strip(left_strip_end - strip_width, left_strip_end,
			left_y + 1.8 * unit, unit, false)
		_draw_lime_strip(right_strip_start, right_strip_start + strip_width,
			right_y - 4.8 * unit, unit, true)

		if clock_font == null:
			return

		var font_size: int = maxi(6, roundi(8.0 * unit))
		var code_width: float = _fixed_text_width(clock_font, timecode_text, font_size)
		var step: float = maxf(168.0 * unit, code_width + 42.0 * unit)
		var offset: float = fposmod(elapsed * ticker_speed * unit, step)
		var count: int = ceili(w / step) + 2
		var baseline: float = center.y + (
			clock_font.get_ascent(font_size) - clock_font.get_descent(font_size)
		) * 0.5

		for i in range(count):
			var x: float = float(i) * step - offset
			_draw_fixed_text(clock_font, Vector2(x, baseline), timecode_text, font_size,
				Color(0.68, 0.81, 0.78, 0.55))

	# Короткие движущиеся штрихи вдоль экранной направляющей.
	func _draw_rail_accents(w: float, plate: Rect2, left_y: float, right_y: float, unit: float, strip_width: float) -> void:
		var step: float = 94.0 * unit
		var shift: float = fposmod(elapsed * 16.0 * unit, step)
		var count: int = ceili(w / step) + 2
		for i in range(count):
			var x: float = float(i) * step - shift
			var pulse: float = 0.5 + 0.5 * sin(elapsed * 1.1 + float(i) * 1.9)
			var length: float = lerpf(8.0, 19.0, pulse) * unit
			var color := Color(0.66, 0.86, 0.79, rail_accent_opacity * lerpf(0.28, 1.0, pulse))
			var left_start: float = maxf(0.0, x)
			var left_end: float = minf(plate.position.x - strip_width, x + length)
			if left_end > left_start:
				draw_rect(Rect2(left_start, left_y - 2.3 * unit, left_end - left_start, maxf(0.6, unit)), color)
			var right_start: float = maxf(plate.end.x + strip_width, x)
			var right_end: float = minf(w, x + length)
			if right_end > right_start:
				draw_rect(Rect2(right_start, right_y + 1.3 * unit, right_end - right_start, maxf(0.6, unit)), color)

	func _draw_lime_strip(start_x: float, end_x: float, y: float, unit: float, fade_in: bool) -> void:
		var span: float = maxf(end_x - start_x, 0.01)
		var count: int = 21
		var height: float = 3.0 * unit

		for i in range(count):
			var phase: float = fposmod(elapsed / 4.5 + float(i) / float(count), 1.0)
			var progress: float = 0.5 - cos(phase * PI) * 0.5
			var x: float = start_x + progress * span
			var ramp: float = smoothstep(0.0, 1.0, progress)
			var opacity: float = ramp if fade_in else 1.0 - ramp
			var pulse: float = sin(PI * phase)
			var dash_width: float = minf(
				span / float(count) * lerpf(0.23, 0.72, pulse), end_x - x)
			var color: Color = Color("#38b72b").lerp(Color("#b1ef69"), pulse)
			color.a = opacity

			if dash_width > 0.0 and opacity > 0.001:
				draw_rect(Rect2(x, y, dash_width, height), color)

	# Малые кольца с исправленными радиусами и подписями на концах.
	func _phase_arc(center: Vector2, radius: float, phase: float,
		width: float, color: Color) -> void:
		var progress: float = clampf(phase, 0.0, 1.0)

		if progress <= 0.00001:
			return

		var points: int = maxi(3, ceili(128.0 * progress))
		draw_arc(center, radius, -PI * 0.5, -PI * 0.5 + TAU * progress,
			points, color, maxf(0.5, width), true)

	func _draw_small_clock(center: Vector2, radius: float,
		plate: Rect2, unit: float) -> void:
		var hours_inner: float = radius * 0.64
		var hours_width: float = radius * (0.13 / 1.5)
		var hours_radius: float = hours_inner + hours_width * 0.5
		var minutes_outer: float = radius * 0.86
		var minutes_width: float = radius * 0.035
		var minutes_radius: float = minutes_outer - minutes_width * 0.5
		var seconds_width: float = maxf(0.75 * unit, radius * 0.018 / 2.78)

		_phase_arc(center, hours_radius, hour_phase,
			hours_width + 4.0 * unit, Color(0.09, 0.58, 0.46, 0.14))
		_phase_arc(center, minutes_radius, minute_phase,
			minutes_width + 3.0 * unit, Color(0.24, 0.67, 0.57, 0.13))

		_phase_arc(center, hours_radius, hour_phase,
			hours_width, Color("#259d89"))
		_phase_arc(center, minutes_radius, minute_phase,
			minutes_width, Color("#55b9ac"))
		_phase_arc(center, radius, second_phase, seconds_width,
			Color(0.84, 0.92, 0.91, 0.90))

		_phase_arc(center, hours_inner, 1.0,
			0.80 * unit, Color(0.68, 0.82, 0.80, 0.72))
		_phase_arc(center, minutes_outer, 1.0,
			1.15 * unit, Color(0.76, 0.88, 0.85, 0.82))

		var hour_angle: float = hour_phase * TAU
		var minute_angle: float = minute_phase * TAU
		var hour_direction := Vector2(sin(hour_angle), -cos(hour_angle))
		var minute_direction := Vector2(sin(minute_angle), -cos(minute_angle))
		var hour_end: Vector2 = center + hour_direction * hours_radius
		var minute_end: Vector2 = center + minute_direction * minutes_radius

		draw_line(center, hour_end, Color(0.40, 0.67, 0.60, 0.45), 0.75 * unit, true)
		draw_line(center, minute_end, Color(0.67, 0.77, 0.75, 0.49), 0.70 * unit, true)

		if clock_font != null:
			var parts: PackedStringArray = timecode_text.split(":")
			if parts.size() == 4:
				_draw_tip_timecode(center + hour_direction * (hours_radius + 7.0 * unit),
					hour_direction, "", parts[0],
					":" + parts[1] + ":" + parts[2] + ":" + parts[3], unit)
				_draw_tip_timecode(center + minute_direction * (minutes_radius + 7.0 * unit),
					minute_direction, parts[0] + ":", parts[1],
					":" + parts[2] + ":" + parts[3], unit)

		_draw_clock_plate(center, plate, hours_inner, unit)

	func _draw_tip_timecode(anchor: Vector2, radial: Vector2, prefix: String,
		primary: String, suffix: String, unit: float) -> void:
		var primary_size: int = maxi(9, roundi(13.0 * unit))
		var secondary_size: int = maxi(7, roundi(9.0 * unit))
		var prefix_width: float = _fixed_text_width(clock_font, prefix, secondary_size)
		var primary_width: float = _fixed_text_width(clock_font, primary, primary_size)
		var suffix_width: float = _fixed_text_width(clock_font, suffix, secondary_size)
		var total_width: float = prefix_width + primary_width + suffix_width
		var x: float = anchor.x - total_width * 0.5

		if radial.x > 0.33:
			x = anchor.x + 3.0 * unit
		elif radial.x < -0.33:
			x = anchor.x - total_width - 3.0 * unit

		x = clampf(x, 2.0 * unit, maxf(2.0 * unit,
			get_viewport_rect().size.x - total_width - 2.0 * unit))

		var y: float = anchor.y + (
			clock_font.get_ascent(primary_size) - clock_font.get_descent(primary_size)
		) * 0.5

		_draw_fixed_text(clock_font, Vector2(x, y), prefix, secondary_size, Color("#aecac5"))
		_draw_fixed_text(clock_font, Vector2(x + prefix_width, y), primary, primary_size, Color("#e1efed"))
		_draw_fixed_text(clock_font, Vector2(x + prefix_width + primary_width, y), suffix,
			secondary_size, Color("#aecac5"))

	# Границы рамки заканчиваются в точках пересечения с внутренним кругом.
	func _draw_clock_plate(center: Vector2, plate: Rect2, inner_radius: float, unit: float) -> void:
		var left: float = plate.position.x
		var right: float = plate.end.x
		var top: float = plate.position.y
		var bottom: float = plate.end.y
		var left_y: float = top + plate.size.y * 0.21
		var right_y: float = bottom - plate.size.y * 0.21
		var arm: float = 6.0 * unit
		var line_color := Color(0.65, 0.78, 0.75, 0.85)
		var width: float = maxf(0.65, 0.9 * unit)
		draw_rect(plate, Color(0.01, 0.022, 0.021, 0.97))

		var top_dy: float = top - center.y
		var bottom_dy: float = bottom - center.y
		var top_chord: float = sqrt(maxf(0.0, inner_radius * inner_radius - top_dy * top_dy))
		var bottom_chord: float = sqrt(maxf(0.0, inner_radius * inner_radius - bottom_dy * bottom_dy))
		var top_left: float = clampf(center.x - top_chord, left, right)
		var top_right: float = clampf(center.x + top_chord, left, right)
		var bottom_left: float = clampf(center.x - bottom_chord, left, right)
		var bottom_right: float = clampf(center.x + bottom_chord, left, right)
		var upper_left := PackedVector2Array([
			Vector2(left, left_y), Vector2(left, top), Vector2(top_left, top)
		])
		var upper_right := PackedVector2Array([
			Vector2(top_right, top), Vector2(right, top), Vector2(right, top + arm)
		])
		var lower_left := PackedVector2Array([
			Vector2(left, bottom - arm), Vector2(left, bottom), Vector2(bottom_left, bottom)
		])
		var lower_right := PackedVector2Array([
			Vector2(bottom_right, bottom), Vector2(right, bottom), Vector2(right, right_y)
		])
		draw_polyline(upper_left, line_color, width, true)
		draw_polyline(upper_right, line_color, width, true)
		draw_polyline(lower_left, line_color, width, true)
		draw_polyline(lower_right, line_color, width, true)

		if clock_font == null:
			return
		var font_size: int = maxi(12, roundi(25.0 * unit))
		var text_width: float = _fixed_text_width(clock_font, clock_text, font_size)
		var x: float = center.x - text_width * 0.5
		var baseline: float = center.y + (
			clock_font.get_ascent(font_size) - clock_font.get_descent(font_size)
		) * 0.5
		_draw_fixed_text(clock_font, Vector2(x, baseline), clock_text, font_size, Color("#d8e9e6"))

	# Логотип и подпись канала, без обязательных изображений.
	func _draw_branding(viewport_size: Vector2, unit: float) -> void:
		if station_logo != null and logo_opacity > 0.0:
			var texture_size: Vector2 = station_logo.get_size()
			if texture_size.x > 0.0 and texture_size.y > 0.0:
				var maximum: Vector2 = logo_max_size_at_720p * unit
				var fit: float = minf(maximum.x / texture_size.x, maximum.y / texture_size.y)
				if fit > 0.0:
					var size: Vector2 = texture_size * fit
					var logo_position: Vector2 = viewport_size * logo_anchor
					draw_texture_rect(station_logo, Rect2(logo_position, size), false, Color(1.0, 1.0, 1.0, logo_opacity))

		if station_caption.is_empty() or clock_font == null:
			return
		var opacity: float = 1.0
		if caption_repeat_seconds > 0.0:
			var visible_duration: float = minf(caption_visible_seconds, caption_repeat_seconds)
			var phase: float = fposmod(elapsed, caption_repeat_seconds)
			if phase >= visible_duration:
				return
			var fade: float = minf(0.35, visible_duration * 0.25)
			opacity = smoothstep(0.0, fade, phase) * (1.0 - smoothstep(visible_duration - fade, visible_duration, phase))
		var font_size: int = maxi(8, roundi(float(caption_size_at_720p) * unit))
		var available: float = viewport_size.x * 0.80
		var text_width: float = _fixed_text_width(clock_font, station_caption, font_size)
		if text_width > available:
			font_size = maxi(8, floori(float(font_size) * available / text_width))
			text_width = _fixed_text_width(clock_font, station_caption, font_size)
		var anchor: Vector2 = viewport_size * caption_anchor
		var baseline: float = anchor.y + (clock_font.get_ascent(font_size) - clock_font.get_descent(font_size)) * 0.5
		var color: Color = caption_color
		color.a *= opacity
		_draw_fixed_text(clock_font, Vector2(anchor.x - text_width * 0.5, baseline), station_caption, font_size, color)

	# Скрытая по умолчанию индикация частоты кадров и источника времени.
	func _draw_performance(viewport_size: Vector2, unit: float) -> void:
		var font: Font = ThemeDB.fallback_font
		var font_size: int = maxi(10, roundi(14.0 * unit))
		var lines: Array[String] = [
			"%s  |  %.1f FPS  |  %s  |  %s" % [time_mode_label, fps, fps_mode_label, music_status_label],
			resolution_label
		]
		if not benchmark_label.is_empty():
			lines.append(benchmark_label)
		var text_width: float = 0.0
		for line in lines:
			text_width = maxf(text_width, font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x)
		var line_step: float = font.get_height(font_size) + 2.0 * unit
		var text_position := Vector2(viewport_size.x - text_width - 25.0 * unit, 16.0 * unit)
		draw_rect(Rect2(text_position - Vector2(8.0, 5.0) * unit, Vector2(text_width + 16.0 * unit, line_step * float(lines.size()) + 8.0 * unit)), Color(0.0, 0.0, 0.0, 0.76))
		for i in range(lines.size()):
			var width: float = font.get_string_size(lines[i], HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x
			var origin := Vector2(viewport_size.x - width - 25.0 * unit, text_position.y + font.get_ascent(font_size) + float(i) * line_step)
			draw_string(font, origin, lines[i], HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size, Color("#c7e9d8"))

	# Нижняя шкала: неподвижные сегменты и случайная форма светового импульса.
	func _draw_bottom_indicator(viewport_size: Vector2, unit: float) -> void:
		var left: float = viewport_size.x * 0.095
		var top: float = viewport_size.y * 0.86
		var width: float = viewport_size.y * 0.225
		var height: float = 10.0 * unit
		var right: float = left + width

		draw_rect(Rect2(left - 2.0 * unit, top - 1.8 * unit,
			width + 4.0 * unit, height + 3.6 * unit),
			Color(0.05, 0.29, 0.23, 0.27))
		draw_rect(Rect2(left, top, width, height), Color("#0b4e45"))

		var count: int = maxi(1, bottom_indicator_segments)
		var segment_width: float = width / float(count)
		var pass_time: float = maxf(0.1, bottom_indicator_pass_seconds)
		var pause_time: float = maxf(0.0, bottom_indicator_pause_seconds)
		var cycle_time: float = pass_time + pause_time
		var cycle_index: int = floori(elapsed / cycle_time)
		if cycle_index != _bottom_indicator_cycle:
			_bottom_indicator_cycle = cycle_index
			_bottom_indicator_gradient_mode = randi_range(0, 2)

		var gradient_left: bool = _bottom_indicator_gradient_mode != 2
		var gradient_right: bool = _bottom_indicator_gradient_mode != 1
		var first_head: int = -2 if gradient_right else 0
		var last_head: int = count + 1 if gradient_left else count - 1
		var steps: int = last_head - first_head + 1
		var phase: float = fposmod(elapsed, cycle_time)
		var active: bool = phase < pass_time
		var step_position: float = phase / pass_time * float(steps)
		var head_position: float = float(first_head) + clampf(step_position - 0.5, 0.0, float(steps - 1))
		var head: int = floori(head_position)
		var blend: float = smoothstep(0.0, 1.0, head_position - float(head))
		var fade: float = 0.0
		if active:
			fade = smoothstep(0.0, 0.5, step_position) * (1.0 - smoothstep(float(steps) - 0.5, float(steps), step_position))
		var gap: float = minf(0.2 * unit, segment_width * 0.2)

		for i in range(count):
			var x: float = left + float(i) * segment_width
			var base_mix: float = 0.28 + 0.16 * sin(float(i) * 0.72 - elapsed * 0.65)
			var base_color: Color = Color("#119786").lerp(Color("#287a56"), base_mix)
			var glow: float = 0.0
			if active:
				var previous_glow: float = _bottom_indicator_glow(i - head, gradient_left, gradient_right)
				var next_glow: float = _bottom_indicator_glow(i - head - 1, gradient_left, gradient_right)
				glow = lerpf(previous_glow, next_glow, blend) * fade
			var color: Color = base_color.lerp(Color("#a5d565"), glow)
			draw_rect(Rect2(x + gap * 0.5, top, segment_width - gap, height), color)

		draw_line(Vector2(left, top), Vector2(right, top),
			Color(0.42, 0.86, 0.63, 0.32), 0.7 * unit, true)

	# Плавная интерполяция сохраняет исходную яркость соседних сегментов.
	func _bottom_indicator_glow(offset: int, gradient_left: bool, gradient_right: bool) -> float:
		if offset == 0:
			return 1.0
		if (offset < 0 and gradient_left) or (offset > 0 and gradient_right):
			if absi(offset) == 1:
				return 0.48
			if absi(offset) == 2:
				return 0.15
		return 0.0

# Вертикальная строка перерисовывается только при смене текста или размеров.
class DirectoryListingOverlay:
	extends Node2D

	var directory_font: Font
	var _listing: String = ""
	var _square_visible: bool = false
	var _viewport_size: Vector2 = Vector2.ZERO
	var _clock_x: float = 0.82
	var _clock_y: float = 0.78
	var _radius_fraction: float = 0.112
	var _metric_size: int = -1
	var _cell_width: float = 0.0
	var _glyph_widths: Dictionary = {}

	func update_listing(viewport_size: Vector2, clock_x: float, clock_y: float,
		radius_fraction: float, listing: String, square_visible: bool) -> void:
		if _viewport_size == viewport_size and _clock_x == clock_x and _clock_y == clock_y and _radius_fraction == radius_fraction and _listing == listing and _square_visible == square_visible:
			return
		_viewport_size = viewport_size
		_clock_x = clock_x
		_clock_y = clock_y
		_radius_fraction = radius_fraction
		_listing = listing
		_square_visible = square_visible
		queue_redraw()

	func _glyph_width(character: String, font_size: int) -> float:
		if not _glyph_widths.has(character):
			_glyph_widths[character] = directory_font.get_string_size(character,
				HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x
		return float(_glyph_widths[character])

	func _prepare_metrics(font_size: int) -> void:
		if font_size == _metric_size:
			return
		_metric_size = font_size
		_glyph_widths.clear()
		_cell_width = 1.0
		var characters: String = "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 /().-_:"
		for i in range(characters.length()):
			_cell_width = maxf(_cell_width, _glyph_width(characters.substr(i, 1), font_size))

	func _draw() -> void:
		if _viewport_size.x <= 0.0 or _viewport_size.y <= 0.0:
			return
		var unit: float = _viewport_size.y / 720.0
		var x: float = _viewport_size.x * _clock_x
		var origin := Vector2(x + 7.0 * unit, _viewport_size.y * 0.075)
		if _square_visible:
			var square_size: float = 3.8 * unit
			draw_rect(Rect2(origin + Vector2(1.0 * unit, -8.0 * unit), Vector2.ONE * square_size),
				Color(0.64, 0.94, 0.29, 0.93))
		if directory_font == null or _listing.is_empty():
			return
		var font_size: int = maxi(7, roundi(9.0 * unit)) # DIRECTORY FONT SIZE
		_prepare_metrics(font_size)
		var cell_width: float = _cell_width
		for i in range(_listing.length()):
			cell_width = maxf(cell_width, _glyph_width(_listing.substr(i, 1), font_size))
		var maximum_length: float = maxf(1.0, _viewport_size.y * (_clock_y - _radius_fraction) - origin.y - 8.0 * unit)
		var horizontal_scale: float = minf(1.0, maximum_length / maxf(1.0, cell_width * float(_listing.length())))
		draw_set_transform(origin, PI * 0.5, Vector2(horizontal_scale, 1.0))
		var color := Color(0.50, 0.84, 0.28, 0.80)
		for i in range(_listing.length()):
			var character: String = _listing.substr(i, 1)
			var glyph_width: float = _glyph_width(character, font_size)
			var px: float = float(i) * cell_width + (cell_width - glyph_width) * 0.5
			draw_string(directory_font, Vector2(px, 0.0), character, HORIZONTAL_ALIGNMENT_LEFT,
				-1.0, font_size, color)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

# Отдельные символы с неизменными координатами и выравниванием по оси.
class FixedTimeText3D:
	extends Node3D

	var text_bounds: Rect2
	var _glyphs: Array[Label3D] = []
	var _value: String = ""

	func _widest_digit(font: Font, font_size: int) -> float:
		var width: float = 0.0
		for digit in range(10):
			width = maxf(width, font.get_string_size(str(digit),
				HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x)
		return width

	func configure(font: Font, pattern: String, primary_start: int, primary_count: int,
		primary_size: int, secondary_size: int, pixel_scale: float, primary_color: Color,
		secondary_color: Color, secondary_y: float, anchor_primary: bool) -> void:
		var primary_digit: float = _widest_digit(font, primary_size)
		var secondary_digit: float = _widest_digit(font, secondary_size)
		var primary_colon: float = font.get_string_size(":", HORIZONTAL_ALIGNMENT_LEFT, -1.0, primary_size).x
		var secondary_colon: float = font.get_string_size(":", HORIZONTAL_ALIGNMENT_LEFT, -1.0, secondary_size).x
		var primary_end: int = primary_start + primary_count
		var widths := PackedFloat32Array()
		var total_width: float = 0.0
		var prefix_width: float = 0.0
		var primary_width: float = 0.0
		var bottom: float = 0.0
		var top: float = 0.0
		for i in range(pattern.length()):
			var is_primary: bool = i >= primary_start and i < primary_end
			var is_colon: bool = pattern.substr(i, 1) == ":"
			var digit_width: float = primary_digit if is_primary else secondary_digit
			var colon_width: float = primary_colon if is_primary else secondary_colon
			var width: float = (colon_width if is_colon else digit_width) * pixel_scale
			widths.append(width)
			total_width += width
			if i < primary_start:
				prefix_width += width
			if is_primary:
				primary_width += width
			var font_size: int = primary_size if is_primary else secondary_size
			var y: float = 0.0 if is_primary else secondary_y
			var half_height: float = font.get_height(font_size) * pixel_scale * 0.5
			bottom = minf(bottom, y - half_height)
			top = maxf(top, y + half_height)

		var anchor_x: float = prefix_width + primary_width * 0.5 if anchor_primary else total_width * 0.5
		var anchor_y: float = 0.0 if anchor_primary else (bottom + top) * 0.5
		var cursor: float = -anchor_x
		for i in range(pattern.length()):
			var is_primary: bool = i >= primary_start and i < primary_end
			var label := Label3D.new()
			label.name = "Glyph%d" % i
			label.font = font
			label.font_size = primary_size if is_primary else secondary_size
			label.pixel_size = pixel_scale
			label.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
			label.outline_size = 0
			label.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			label.billboard = BaseMaterial3D.BILLBOARD_DISABLED
			label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			label.modulate = primary_color if is_primary else secondary_color
			label.text = pattern.substr(i, 1)
			var y: float = (0.0 if is_primary else secondary_y) - anchor_y
			label.position = Vector3(cursor + widths[i] * 0.5, y, 0.0)
			add_child(label)
			_glyphs.append(label)
			cursor += widths[i]
		_value = pattern
		text_bounds = Rect2(-anchor_x - 0.05, bottom - anchor_y - 0.05,
			total_width + 0.10, top - bottom + 0.10)

	func set_uniform_color(color: Color) -> void:
		for glyph in _glyphs:
			if glyph.modulate != color:
				glyph.modulate = color

	func set_value(value: String) -> void:
		if value == _value or value.length() != _glyphs.size():
			return
		for i in range(_glyphs.size()):
			var character: String = value.substr(i, 1)
			if _glyphs[i].text != character:
				_glyphs[i].text = character
		_value = value

# Единственный холст с тайм-кодом для всех пространственных направляющих.
class GuideTextCanvas:
	extends Node2D

	var texture_size: Vector2i
	var _font: Font
	var _font_size: int
	var _digit_width: float = 0.0
	var _colon_width: float = 0.0
	var _glyph_widths: Dictionary = {}
	var _value: String = "00:00:00:00"

	func configure(font: Font, font_size: int) -> void:
		_font = font
		_font_size = font_size
		for digit in range(10):
			var character: String = str(digit)
			var width: float = font.get_string_size(character, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x
			_glyph_widths[character] = width
			_digit_width = maxf(_digit_width, width)
		_colon_width = font.get_string_size(":", HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x
		_glyph_widths[":"] = _colon_width
		texture_size = Vector2i(ceili(_digit_width * 8.0 + _colon_width * 3.0) + 4,
			ceili(font.get_height(font_size)) + 4)

	func set_value(value: String) -> bool:
		if _value == value:
			return false
		_value = value
		queue_redraw()
		return true

	func _draw() -> void:
		if _font == null:
			return
		var text_width: float = _digit_width * 8.0 + _colon_width * 3.0
		var x: float = (float(texture_size.x) - text_width) * 0.5
		var baseline: float = (float(texture_size.y) + _font.get_ascent(_font_size) - _font.get_descent(_font_size)) * 0.5
		for i in range(_value.length()):
			var character: String = _value.substr(i, 1)
			var cell_width: float = _colon_width if character == ":" else _digit_width
			var glyph_width: float = float(_glyph_widths[character])
			draw_string(_font, Vector2(x + (cell_width - glyph_width) * 0.5, baseline),
				character, HORIZONTAL_ALIGNMENT_LEFT, -1.0, _font_size, Color.WHITE)
			x += cell_width
