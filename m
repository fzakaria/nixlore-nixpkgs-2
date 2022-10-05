From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Wed, 05 Oct 2022 17:48:50 +0000
Message-ID: <194578.c1268746516@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1268746516
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Attempted path: share/obs/obs-studio/locale/en-US.ini
Attempted path: /nix/store/kdpiplmmvdgw3yync5wwhp8akkynghnf-obs-studio-28.0.3/share/obs/obs-studio/locale/en-US.ini
Attempted path: share/obs/obs-studio/locale.ini
Attempted path: /nix/store/kdpiplmmvdgw3yync5wwhp8akkynghnf-obs-studio-28.0.3/share/obs/obs-studio/locale.ini
Attempted path: share/obs/obs-studio/themes/Yami.qss
Attempted path: /nix/store/kdpiplmmvdgw3yync5wwhp8akkynghnf-obs-studio-28.0.3/share/obs/obs-studio/themes/Yami.qss
info: Using EGL/X11
info: CPU Name: AMD Ryzen 7 PRO 4750U with Radeon Graphics
info: CPU Speed: 1700.000MHz
info: Physical Cores: 8, Logical Cores: 16
info: Physical Memory: 31329MB Total, 13964MB Free
info: Kernel Version: Linux 5.15.71
info: Distribution: NixOS "22.11"
info: Session Type: x11
info: Window System: X11.0, Vendor: The X.Org Foundation, Version: 1.20.14
info: Qt Version: 5.15.5 (runtime), 5.15.5 (compiled)
info: Portable mode: false
Attempted path: share/obs/obs-studio/themes/Dark/no_sources.svg
Attempted path: /nix/store/kdpiplmmvdgw3yync5wwhp8akkynghnf-obs-studio-28.0.3/share/obs/obs-studio/themes/Dark/no_sources.svg
QMetaObject::connectSlotsByName: No matching signal for on_tbar_position_valueChanged(int)
QMetaObject::connectSlotsByName: No matching signal for on_actionShowTransitionProperties_triggered()
QMetaObject::connectSlotsByName: No matching signal for on_actionHideTransitionProperties_triggered()
info: OBS 28.0.3 (linux)
info: ---------------------------------
info: ---------------------------------
info: audio settings reset:
	samples per sec: 48000
	speakers:        2
	max buffering:   960 milliseconds
	buffering type:  dynamically increasing
info: ---------------------------------
info: Initializing OpenGL...
info: Loading up OpenGL on adapter AMD AMD RENOIR (LLVM 14.0.6, DRM 3.42, 5.15.71)
info: OpenGL loaded successfully, version 4.6 (Core Profile) Mesa 22.1.7, shading language 4.60
info: ---------------------------------
info: video settings reset:
	base resolution:   640x480
	output resolution: 640x480
	downscale filter:  Bicubic
	fps:               30/1
	format:            NV12
	YUV mode:          Rec. 709/Partial
info: NV12 texture support not available
info: P010 texture support not available
info: Audio monitoring device:
	name: Default
	id: default
info: ---------------------------------
info: ---------------------------------
info:   Loaded Modules:
info: ---------------------------------
info: ==== Startup complete ===============================================
**error: Encoder ID 'obs_x264' not found
error: Failed to get properties for encoder '' (ffmpeg_aac)
error: Could not enumerate any AAC encoder bitrates
error: Failed to create aac streaming encoder (simple output)**
info: Freeing OBS context data
warning: 1 views remain at shutdown
info: == Profiler Results =============================
info: run_program_init: 1022.73 ms
info:  ┣OBSApp::AppInit: 3.835 ms
info:  ┃ ┗OBSApp::InitLocale: 0.908 ms
info:  ┗OBSApp::OBSInit: 211.068 ms
info:    ┣obs_startup: 62.216 ms
info:    ┗OBSBasic::OBSInit: 115.947 ms
info:      ┣OBSBasic::InitBasicConfig: 0.134 ms
info:      ┣OBSBasic::ResetAudio: 0.337 ms
info:      ┣OBSBasic::ResetVideo: 114.975 ms
info:      ┣OBSBasic::InitOBSCallbacks: 0.012 ms
info:      ┣OBSBasic::InitHotkeys: 0.041 ms
info:      ┣obs_load_all_modules2: 0.024 ms
info:      ┗OBSBasic::ResetOutputs: 0.132 ms
info: obs_hotkey_thread(25 ms): min=0.348 ms, median=0.943 ms, max=25.107 ms, 99th percentile=25.107 ms, 96.2963% below 25 ms
info: audio_thread(Audio): min=0.017 ms, median=0.025 ms, max=0.04 ms, 99th percentile=0.04 ms
info: obs_graphics_thread(33.3333 ms): min=0.312 ms, median=0.413 ms, max=2.573 ms, 99th percentile=2.573 ms, 100% below 33.333 ms
info:  ┣tick_sources: min=0.001 ms, median=0.002 ms, max=0.003 ms, 99th percentile=0.003 ms
info:  ┣output_frame: min=0.251 ms, median=0.333 ms, max=2.521 ms, 99th percentile=2.521 ms
info:  ┃ ┗gs_context(video->graphics): min=0.246 ms, median=0.329 ms, max=2.518 ms, 99th percentile=2.518 ms
info:  ┃   ┣render_video: min=0.024 ms, median=0.039 ms, max=0.697 ms, 99th percentile=0.697 ms
info:  ┃   ┃ ┗render_main_texture: min=0.017 ms, median=0.029 ms, max=0.687 ms, 99th percentile=0.687 ms
info:  ┃   ┗gs_flush: min=0.006 ms, median=0.01 ms, max=0.018 ms, 99th percentile=0.018 ms
info:  ┗render_displays: min=0.015 ms, median=0.026 ms, max=0.063 ms, 99th percentile=0.063 ms
info: =================================================
info: == Profiler Time Between Calls ==================
info: obs_hotkey_thread(25 ms): min=25.434 ms, median=26.249 ms, max=49.981 ms, 7.69231% within ±2% of 25 ms (0% lower, 92.3077% higher)
info: obs_graphics_thread(33.3333 ms): min=32.577 ms, median=33.343 ms, max=33.926 ms, 95.2381% within ±2% of 33.333 ms (4.7619% lower, 0% higher)
info: =================================================
info: Number of memory leaks: 304
```

Builds now successfully but does not start with this error: `Failed to create aac streaming encoder (simple output)`
