From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Mon, 27 Dec 2021 01:44:55 +0000
Message-ID: <151019.c1001284721@nixpkgs.nixlore.dev>
In-Reply-To: <151019@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#issuecomment-1001284721
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not work for me with pantheon desktop. The session always crashes when i try to login. RX 480
```
Dec 27 02:20:05 gaming systemd[1]: Started X11 Server.
Dec 27 02:20:05 gaming systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Dec 27 02:20:05 gaming systemd[1]: display-manager.service: Failed with result 'exit-code'.
Dec 27 02:20:06 gaming systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 1.
Dec 27 02:20:06 gaming systemd[1]: Stopped X11 Server.
Dec 27 02:20:06 gaming kernel: [drm] amdgpu kernel modesetting enabled.
Dec 27 02:20:06 gaming kernel: [drm] amdgpu version: 5.11.19.21.30
Dec 27 02:20:06 gaming kernel: [drm] OS DRM version: 5.10.0
Dec 27 02:20:06 gaming kernel: amdgpu: CRAT table not found
Dec 27 02:20:06 gaming kernel: amdgpu: Virtual CRAT table created for CPU
Dec 27 02:20:06 gaming kernel: amdgpu: Topology: Add CPU node
Dec 27 02:20:06 gaming systemd[1]: Starting X11 Server...
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: vgaarb: deactivate vga console
Dec 27 02:20:06 gaming kernel: Console: switching to colour dummy device 80x25
Dec 27 02:20:06 gaming kernel: [drm] initializing kernel modesetting (POLARIS10 0x1002:0x67DF 0x174B:0xE347 0xC7).
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: amdgpu: Trusted Memory Zone (TMZ) feature not supported
Dec 27 02:20:06 gaming kernel: [drm] register mmio base: 0x50200000
Dec 27 02:20:06 gaming kernel: [drm] register mmio size: 262144
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 0 <vi_common>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 1 <gmc_v8_0>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 2 <tonga_ih>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 3 <gfx_v8_0>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 4 <sdma_v3_0>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 5 <powerplay>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 6 <dm>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 7 <uvd_v6_0>
Dec 27 02:20:06 gaming kernel: [drm] add ip block number 8 <vce_v3_0>
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: No more image in the PCI ROM
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: amdgpu: Fetched VBIOS from ROM BAR
Dec 27 02:20:06 gaming kernel: amdgpu: ATOM BIOS: 113-2E3470U.O5Y
Dec 27 02:20:06 gaming kernel: [drm] UVD is enabled in VM mode
Dec 27 02:20:06 gaming kernel: [drm] UVD ENC is enabled in VM mode
Dec 27 02:20:06 gaming kernel: [drm] VCE enabled in VM mode
Dec 27 02:20:06 gaming kernel: [drm] vm size is 128 GB, 2 levels, block size is 10-bit, fragment size is 9-bit
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: amdgpu: VRAM: 8192M 0x000000F400000000 - 0x000000F5FFFFFFFF (8192M used)
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: amdgpu: GART: 256M 0x000000FF00000000 - 0x000000FF0FFFFFFF
Dec 27 02:20:06 gaming kernel: [drm] Detected VRAM RAM=8192M, BAR=256M
Dec 27 02:20:06 gaming kernel: [drm] RAM width 256bits GDDR5
Dec 27 02:20:06 gaming kernel: [drm] amdgpu: 8192M of VRAM memory ready
Dec 27 02:20:06 gaming kernel: [drm] amdgpu: 32047M of GTT memory ready.
Dec 27 02:20:06 gaming kernel: [drm] GART: num cpu pages 65536, num gpu pages 65536
Dec 27 02:20:06 gaming kernel: [drm] PCIE GART of 256M enabled (table at 0x000000F400900000).
Dec 27 02:20:06 gaming kernel: [drm] Chained IB support enabled!
Dec 27 02:20:06 gaming kernel: amdgpu: [powerplay] hwmgr_sw_init smu backed is polaris10_smu
Dec 27 02:20:06 gaming kernel: [drm] Found UVD firmware Version: 1.130 Family ID: 16
Dec 27 02:20:06 gaming kernel: [drm] Found VCE firmware Version: 53.26 Binary ID: 3
Dec 27 02:20:06 gaming kernel: [drm] Display Core initialized with v3.2.140!
Dec 27 02:20:06 gaming kernel: snd_hda_intel 0000:01:00.1: bound 0000:01:00.0 (ops amdgpu_dm_audio_component_bind_ops [amdgpu])
Dec 27 02:20:06 gaming systemd[1]: Started X11 Server.
Dec 27 02:20:06 gaming kernel: thermal LNXTHERM:00: registered as thermal_zone2
Dec 27 02:20:06 gaming kernel: ACPI: Thermal Zone [TZ10] (17 C)
Dec 27 02:20:06 gaming kernel: thermal LNXTHERM:01: registered as thermal_zone3
Dec 27 02:20:06 gaming kernel: ACPI: Thermal Zone [TZ00] (28 C)
Dec 27 02:20:06 gaming kernel: [drm] UVD and UVD ENC initialized successfully.
Dec 27 02:20:06 gaming systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Dec 27 02:20:06 gaming systemd[1]: display-manager.service: Failed with result 'exit-code'.
Dec 27 02:20:06 gaming kernel: [drm] VCE initialized successfully.
Dec 27 02:20:06 gaming kernel: kfd kfd: amdgpu: Allocated 3969056 bytes on gart
Dec 27 02:20:06 gaming kernel: amdgpu: SRAT table not found
Dec 27 02:20:06 gaming kernel: amdgpu: Virtual CRAT table created for GPU
Dec 27 02:20:06 gaming kernel: amdgpu: Topology: Add dGPU node [0x67df:0x1002]
Dec 27 02:20:06 gaming kernel: kfd kfd: amdgpu: added device 1002:67df
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: amdgpu: SE 4, SH per SE 1, CU per SH 9, active_cu_number 36
Dec 27 02:20:06 gaming kernel: [drm] fb mappable at 0x40E30000
Dec 27 02:20:06 gaming kernel: [drm] vram apper at 0x40000000
Dec 27 02:20:06 gaming kernel: [drm] size 14745600
Dec 27 02:20:06 gaming kernel: [drm] fb depth is 24
Dec 27 02:20:06 gaming kernel: [drm]    pitch is 10240
Dec 27 02:20:06 gaming kernel: fbcon: amdgpudrmfb (fb0) is primary device
Dec 27 02:20:06 gaming kernel: Console: switching to colour frame buffer device 180x56
Dec 27 02:20:06 gaming systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 2.
Dec 27 02:20:06 gaming systemd[1]: Stopped X11 Server.
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: [drm] fb0: amdgpudrmfb frame buffer device
Dec 27 02:20:06 gaming systemd[1]: Starting X11 Server...
Dec 27 02:20:06 gaming kernel: amdgpu 0000:01:00.0: amdgpu: Using BACO for runtime pm
Dec 27 02:20:06 gaming kernel: [drm] Initialized amdgpu 3.42.0 20150101 for 0000:01:00.0 on minor 0
Dec 27 02:20:07 gaming systemd[1]: Started X11 Server.
...
Dec 27 02:20:44 gaming xsession[1965]: gnome-session-is-accelerated: No hardware 3D support.
Dec 27 02:20:44 gaming xsession[1955]: gnome-session-check-accelerated: GL Helper exited with code 256
Dec 27 02:20:44 gaming xsession[1966]: amdgpu_device_initialize: amdgpu_get_auth (1) failed (-1)
Dec 27 02:20:44 gaming xsession[1966]: amdgpu_device_initialize: amdgpu_get_auth (1) failed (-1)
Dec 27 02:20:44 gaming gnome-session-c[1966]: eglInitialize() failed
Dec 27 02:20:44 gaming xsession[1955]: gnome-session-check-accelerated: GLES Helper exited with code 256
Dec 27 02:20:44 gaming xsession[1943]: gnome-session-binary[1943]: DEBUG(+): hardware acceleration check failed: Child process exited with code 1
Dec 27 02:20:44 gaming gnome-session-binary[1943]: DEBUG(+): hardware acceleration check failed: Child process exited with code 1

```
