From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Sun, 26 Dec 2021 14:21:23 +0000
Message-ID: <94032.c1001190375@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001190375
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I just started it again to capture the resolve output log, and this time it launched right away without problems.

Before I even imported any clips, I got a "GPU Memory full" message - that's integrated graphics for you I guess.

  Start of DebugLog.txt
<pre>`
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,210 | Running DaVinci Resolve v17.4.1.0004 (Linux/Clang x86_64)
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,210 | BMD_BUILD_UUID 254c9474-fc7e-4bd1-8cc2-2eda11ec6601
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,210 | BMD_GIT_COMMIT 89abac8875e8bcbb2c29a852b2599b31b4ec544f
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,210 | Starting GPUDetect 1.2-a3
0x7ffbad2026c0 | GPUDetect            | ERROR | 2021-12-26 14:58:49,480 | X11 logs not found.
0x7ffbad2026c0 | GPUDetect            | ERROR | 2021-12-26 14:58:49,481 | No Main Display GPU found and no monitors found to match, defaulting to gpu:e28b6a0b.7a43db71.
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 | Done in 270 ms.
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 | Detected System:
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |   - OS: Linux NixOS 21.11 (Porcupine)
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |   - Model: LENOVO 20UES00L00
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |   - System ID: 60d1c5ee91124ff1907c74f4dff52994
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |   - CPU: AMD Ryzen 7 PRO 4750U with Radeon Graphics, 16 threads, x86-64
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |   - RAM: 2.5 GiB used of 30.7 GiB
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 | Detected 1 GPUs:
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |   - "AMD Device 1636" (gpu:e28b6a0b.7a43db71) <- Main Display GPU
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |     Discrete, 12 MiB used of 512 MiB VRAM, PCI:7:0
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 |     Matches: OpenCL
0x7ffbad2026c0 | GPUDetect            | INFO  | 2021-12-26 14:58:49,481 | Detected 1 monitors:
0x7ffbad2026c0 | Main.GPUConfig       | INFO  | 2021-12-26 14:58:49,481 | Compute API set to automatic, defaulting to OpenCL.
0x7ffbad2026c0 | Main.GPUConfig       | INFO  | 2021-12-26 14:58:49,481 | Selected compute API: OpenCL
0x7ffbad2026c0 | Main.GPUConfig       | INFO  | 2021-12-26 14:58:49,481 | Automatic GPU Selection:
0x7ffbad2026c0 | Main.GPUConfig       | INFO  | 2021-12-26 14:58:49,481 |   - "AMD Device 1636" (gpu:e28b6a0b.7a43db71)
0x7ffbad2026c0 | IO                   | INFO  | 2021-12-26 14:58:49,481 | RED InitializeSdk with library path at /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs
0x7ffbad2026c0 | IO                   | INFO  | 2021-12-26 14:58:49,526 | R3DAPI 8.0.4-52A07 (20210708 Lx64S) R3DSDK 8.0.4-52A07 (20210708 Lx64D C3B1) RED OPENCL 8.0.4-50959 (20210708) [/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/] init is successful
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,526 | 0 RED rocket cards available
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,526 | Decklink model name: '', version: ''
0x7ffbad2026c0 | DVIP                 | INFO  | 2021-12-26 14:58:49,526 | DVIP release/17.4.1 build 6 (18220cf89913c0157b01513791bf5b2454d6aa75). Release, version 17.4.1.
0x7ffb87b79640 | IO                   | INFO  | 2021-12-26 14:58:49,527 | Using DNxHR library v2.7.0.10r
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
0x7ffb8837a640 | Fusion               | INFO  | 2021-12-26 14:58:49,836 | Fusion Build: 6ed4fd1d_0007 (Oct 28 2021 15:53:36)
0x7ffb87b79640 | IO                   | INFO  | 2021-12-26 14:58:49,836 | IO codec library load completed in 309 ms.
0x7ffa709fb640 | Fusion               | INFO  | 2021-12-26 14:58:49,839 | fusionsystem: = "/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so"
0x7ffa709fb640 | Fusion               | INFO  | 2021-12-26 14:58:49,844 | FusionLibs: = "/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/"
0x7ffa709fb640 | Fusion               | INFO  | 2021-12-26 14:58:49,844 | UserData:   = "/home/s-ol/.local/share/DaVinciResolve/Fusion"
0x7ffa709fb640 | Fusion               | INFO  | 2021-12-26 14:58:49,844 | Profiles:   = "UserData:Profiles/"
Attribute Qt::AA_ShareOpenGLContexts must be set before QCoreApplication is created.
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,892 | Finished loading Application style sheet
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,914 | Show splash screen
0x7ffbad2026c0 | Main                 | INFO  | 2021-12-26 14:58:49,914 | Show splash screen message: Starting Up
ldconfig: Can't open cache file /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/etc/ld.so.cache
: No such file or directory
ldconfig: Can't open cache file /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/etc/ld.so.cache
: No such file or directory
Local.Speed.Debug switched OFF - ''
0x7ffa4dce1640 | LeManager            | INFO  | 2021-12-26 14:58:50,134 | 521, 29
0x7ffbad2026c0 | BtCommon             | INFO  | 2021-12-26 14:58:50,134 | Memory config: reserved=6000M pinned=4000M log=0
0x7ffbad2026c0 | BtCommon             | INFO  | 2021-12-26 14:58:50,135 | Using default pooled memory manager
0x7ffa4d4e0640 | BtCommon             | INFO  | 2021-12-26 14:58:50,135 | BtResourceManager Process Thread Started
0x7ffbad2026c0 | SyManager            | INFO  | 2021-12-26 14:58:50,145 | Total: 20, NumDtThreads: 8, NumComms: 0, NumSites: 1

0x7ffbad2026c0 | SyManager            | INFO  | 2021-12-26 14:58:50,145 | Lookaheads -> playback = 20, record = 20, stop = 2
`</pre>

  later part that repeats often
<pre>`
0x7ffa1f47c640 | GPU.SingleBoardMgr   | INFO  | 2021-12-26 15:13:12,861 | Flushing GPU memory...
0x7ffa1f47c640 | UI.GLTexPool         | INFO  | 2021-12-26 15:13:12,861 | Released 31 MiB in 2 unused textures.
0x7ffa1f47c640 | DVIP                 | ERROR | 2021-12-26 15:13:12,869 | Failed to register OpenGL object for OpenCL interop: CL_MEM_OBJECT_ALLOCATION_FAILURE.
0x7ffa1f47c640 | UI.GLTexPool         | ERROR | 2021-12-26 15:13:12,869 | Failed to register OpenGL texture to compute API.
0x7ffa1f47c640 | UI.GLInterop         | ERROR | 2021-12-26 15:13:12,869 | MainPlayer: Failed to un-map texture, Handle62 is unknown.
0x7ffa1f47c640 | GPU.SingleBoardMgr   | ERROR | 2021-12-26 15:13:12,869 | Out-of-memory exception caught, purging memory: Packer OpenGL interop failed.
0x7ffa1f47c640 | GPU.SingleBoardMgr   | INFO  | 2021-12-26 15:13:12,869 | Flushing GPU memory...
0x7ffa1f47c640 | UI.GLTexPool         | INFO  | 2021-12-26 15:13:12,869 | Released 0 MiB in 0 unused textures.
0x7ffa1f47c640 | DVIP                 | ERROR | 2021-12-26 15:13:12,874 | Failed to register OpenGL object for OpenCL interop: CL_MEM_OBJECT_ALLOCATION_FAILURE.
0x7ffa1f47c640 | UI.GLTexPool         | ERROR | 2021-12-26 15:13:12,874 | Failed to register OpenGL texture to compute API.
0x7ffa1f47c640 | UI.GLInterop         | ERROR | 2021-12-26 15:13:12,874 | MainPlayer: Failed to un-map texture, Handle62 is unknown.
0x7ffa1f47c640 | GPU.SingleBoardMgr   | ERROR | 2021-12-26 15:13:12,874 | Out-of-memory exception caught, purging memory: Packer OpenGL interop failed.
0x7ffa1f47c640 | GPU.SingleBoardMgr   | INFO  | 2021-12-26 15:13:12,894 | Flushing GPU memory...
0x7ffa1f47c640 | UI.GLTexPool         | INFO  | 2021-12-26 15:13:12,894 | Released 15 MiB in 1 unused textures.
0x7ffa1f47c640 | DVIP                 | ERROR | 2021-12-26 15:13:12,900 | Failed to register OpenGL object for OpenCL interop: CL_MEM_OBJECT_ALLOCATION_FAILURE.
0x7ffa1f47c640 | UI.GLTexPool         | ERROR | 2021-12-26 15:13:12,900 | Failed to register OpenGL texture to compute API.
0x7ffa1f47c640 | UI.GLInterop         | ERROR | 2021-12-26 15:13:12,900 | MainPlayer: Failed to un-map texture, Handle63 is unknown.
0x7ffa1f47c640 | GPU.SingleBoardMgr   | ERROR | 2021-12-26 15:13:12,900 | Out-of-memory exception caught, purging memory: Packer OpenGL interop failed.
0x7ffa1f47c640 | GPU.SingleBoardMgr   | INFO  | 2021-12-26 15:13:12,900 | Flushing GPU memory...
0x7ffa1f47c640 | UI.GLTexPool         | INFO  | 2021-12-26 15:13:12,900 | Released 0 MiB in 0 unused textures.
0x7ffa1f47c640 | DVIP                 | ERROR | 2021-12-26 15:13:12,904 | Failed to register OpenGL object for OpenCL interop: CL_MEM_OBJECT_ALLOCATION_FAILURE.
0x7ffa1f47c640 | UI.GLTexPool         | ERROR | 2021-12-26 15:13:12,904 | Failed to register OpenGL texture to compute API.
0x7ffbad2026c0 | UI.GLInterop         | ERROR | 2021-12-26 15:13:12,904 | MainPlayer: Failed to get texture, Handle61 is unknown.
0x7ffbad2026c0 | UI                   | ERROR | 2021-12-26 15:13:12,904 | Invalid handle, and failed to get previous texture.
0x7ffa1f47c640 | UI.GLInterop         | ERROR | 2021-12-26 15:13:12,904 | MainPlayer: Failed to un-map texture, Handle63 is unknown.
0x7ffbad2026c0 | UI                   | WARN  | 2021-12-26 15:13:12,904 | Unable to submit frame to GPU scopes, legacy OpenGL uploads not supported (Player Model).
</pre>`

As for video decoding, I'm not sure how to check whether hardware acceleration is working properly. On some starts it does decode a DNxHD video, but then crash shortly after seeking around in it (bad crash - screen freezes, have to reboot computer).
On another start instead it would not decode the video at all, it just remained gray and playback would be stopped (red play icon) both in the media and in the timeline view.
