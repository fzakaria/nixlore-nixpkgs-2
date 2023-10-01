From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] davinci-resolve: 18.5.1 -> 18.6.2; add studio variant; various improvements
Date: Sun, 01 Oct 2023 01:12:43 +0000
Message-ID: <255577.c1741907632@nixpkgs.nixlore.dev>
In-Reply-To: <255577@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577#issuecomment-1741907632
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall
```
0x7f4423c36100 | Main                 | INFO  | 2023-10-01 01:08:59,417 | Running DaVinci Resolve v18.6.0.0009 (Linux/Clang x86_64)
0x7f4423c36100 | Main                 | INFO  | 2023-10-01 01:08:59,417 | BMD_BUILD_UUID 445d7d93-25e8-4e6d-a54e-1bb3ee745c58
0x7f4423c36100 | Main                 | INFO  | 2023-10-01 01:08:59,417 | BMD_GIT_COMMIT 2541dac8b8ea4bd08de600b58edcb7d95aa657bc
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,418 | Starting GPUDetect 1.2_5-a6
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,458 | Done in 40 ms.
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,458 | Detected System:
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,458 |   - OS: Linux NixOS 23.11 (Tapir)
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 |   - NVIDIA GPU Driver: 530.41, supports CUDA 12.1
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 | Detected 1 GPUs:
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 |   - "NVIDIA GeForce GTX 970" (gpu:.) <- Main Display GPU
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 |     Discrete, 1001 MiB used of 3.8 GiB VRAM, PCI:1:0.0
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 |     Matches: CUDA, NVML, OpenCL, XOrg
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 | Detected 1 monitors:
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 |   - "Monitor" <- Main Monitor
0x7f4423c36100 | GPUDetect            | INFO  | 2023-10-01 01:08:59,459 |     1920x1080, connected to "NVIDIA GeForce GTX 970" (gpu:.)
0x7f4423c36100 | Main.GPUConfig       | INFO  | 2023-10-01 01:08:59,459 | Compute API set to automatic, defaulting to CUDA.
0x7f4423c36100 | Main.GPUConfig       | INFO  | 2023-10-01 01:08:59,459 | Selected compute API: CUDA
0x7f4423c36100 | Main.GPUConfig       | INFO  | 2023-10-01 01:08:59,459 | Automatic GPU Selection:
0x7f4423c36100 | Main.GPUConfig       | INFO  | 2023-10-01 01:08:59,459 |   - "NVIDIA GeForce GTX 970" (gpu:.)
0x7f4423c36100 | IO                   | INFO  | 2023-10-01 01:08:59,459 | RED InitializeSdk with library path at /nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs
0x7f4423c36100 | IO                   | INFO  | 2023-10-01 01:08:59,544 | R3DAPI 8.4.0-53216 (20230817 Lx64S) R3DSDK 8.4.0-53216 (20230817 Lx64D C3B1) RED CUDA 8.4.0-53119 (20230817) [/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/] init is successful
0x7f4423c36100 | Main                 | INFO  | 2023-10-01 01:08:59,544 | 0 RED rocket cards available
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
0x7f4423c36100 | Main                 | INFO  | 2023-10-01 01:08:59,544 | Decklink model name: '', version: ''
0x7f4423c36100 | DVIP                 | INFO  | 2023-10-01 01:08:59,545 | DVIP release/18.6 build 55 (09e427705030d24eec0372de1481ce0665aea4ed). Release, version 18.6.0.
0x7f43d1fe9680 | IO                   | INFO  | 2023-10-01 01:08:59,545 | Using DNxHR library v2.7.3.27r
0x7f43d0bff680 | SyManager            | ERROR | 2023-10-01 01:08:59,699 | GetProjectLibraries() - Access token is empty
0x7f43d27ea680 | Fusion               | INFO  | 2023-10-01 01:08:59,842 | Fusion Build: c63e6e87_0032 (Sep 14 2023 12:30:53)
0x7f43d1fe9680 | IO                   | INFO  | 2023-10-01 01:08:59,843 | NVDEC is using upto (504) MB
0x7f43b27ff680 | Fusion               | INFO  | 2023-10-01 01:08:59,845 | fusionsystem: = "/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/Fusion/libfusionsystem.so"
0x7f43b27ff680 | Fusion               | INFO  | 2023-10-01 01:08:59,848 | FusionLibs: = "/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/Fusion/"
0x7f43b27ff680 | Fusion               | INFO  | 2023-10-01 01:08:59,848 | UserData:   = "/home/me/.local/share/DaVinciResolve/Fusion"
0x7f43b27ff680 | Fusion               | INFO  | 2023-10-01 01:08:59,848 | Profiles:   = "UserData:Profiles/"
0x7f43d1fe9680 | IO                   | ERROR | 2023-10-01 01:08:59,853 | The selected Nvidia GPU has no decode capability
0x7f43d1fe9680 | IO                   | INFO  | 2023-10-01 01:08:59,864 | Nvidia GPU (0) is initialised as decoding and encoding device.
0x7f43d1fe9680 | IO                   | INFO  | 2023-10-01 01:08:59,866 | IO codec library load completed in 321 ms.
Cannot mix incompatible Qt library (5.15.10) with this library (5.15.2)


==========[CRASH DUMP]==========
#TIME Sun Oct  1 01:08:59 2023 - Uptime 00:00:00 (hh:mm:ss)
#PROGRAM_NAME DaVinci Resolve v18.6.0.0009 (Linux/Clang x86_64)
#BMD_ARCHITECTURE x86_64
#BMD_BUILD_UUID 445d7d93-25e8-4e6d-a54e-1bb3ee745c58
#BMD_GIT_COMMIT 2541dac8b8ea4bd08de600b58edcb7d95aa657bc
#BMD_UTIL_VERSION 18.6.0.0009
#OS Linux

/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/bin/resolve() [0x48069c9]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/bin/resolve() [0x4805db0]
/usr/lib/libc.so.6(+0x38d30) [0x7f4426052d30]
/usr/lib/libc.so.6(+0x87a8c) [0x7f44260a1a8c]
/usr/lib/libc.so.6(gsignal+0x16) [0x7f4426052c86]
/usr/lib/libc.so.6(abort+0xd7) [0x7f442603c8ba]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/libQt5Core.so.5(+0xa7bd6) [0x7f44128a7bd6]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/libQt5Core.so.5(_ZNK14QMessageLogger5fatalEPKcz+0xbd) [0x7f44128a90e1]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/libQt5Core.so.5(+0x2bd23a) [0x7f4412abd23a]
/nix/store/1rk1vm7bh9gwcmjqds1sbkki0dd24g4i-qtstyleplugins-unstable-2017-03-11/lib/qt-5.15.10/plugins/styles/libqgtk2style.so(+0x2706e) [0x7f441d83406e]
/nix/store/1rk1vm7bh9gwcmjqds1sbkki0dd24g4i-qtstyleplugins-unstable-2017-03-11/lib/qt-5.15.10/plugins/styles/libqgtk2style.so(+0x1585e) [0x7f441d82285e]
/nix/store/1rk1vm7bh9gwcmjqds1sbkki0dd24g4i-qtstyleplugins-unstable-2017-03-11/lib/qt-5.15.10/plugins/styles/libqgtk2style.so(+0x2972d) [0x7f441d83672d]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/libQt5Widgets.so.5(_ZN13QStyleFactory6createERK7QString+0xee) [0x7f443a5d97de]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/libQt5Widgets.so.5(_ZN19QApplicationPrivate10initializeEv+0xa5) [0x7f443a565a35]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/libQt5Widgets.so.5(_ZN19QApplicationPrivate4initEv+0x65) [0x7f443a564f65]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/libs/libQt5Widgets.so.5(_ZN12QApplicationC2ERiPPci+0xa9) [0x7f443a564ec9]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/bin/resolve() [0x251ca58]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/bin/resolve() [0x24c6ed4]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/bin/resolve() [0x24c15fe]
/usr/lib/libc.so.6(+0x23ace) [0x7f442603dace]
/usr/lib/libc.so.6(__libc_start_main+0x89) [0x7f442603db89]
/nix/store/2f5q1993fbmi52015xids2mkfpzi5220-davinci-resolve-18.6/bin/resolve() [0x24c024b]
Signal Number = 6

================================
0x7f4423c36100 | CrashReport          | ERROR | 2023-10-01 01:09:00,432 | Compress() : Failed to add file:/home/me/.local/share/DaVinciResolve/configs/UI.preset to archive.
0x7f4423c36100 | CrashReport          | ERROR | 2023-10-01 01:09:00,432 | Compress() : Failed to add file:/home/me/.local/share/DaVinciResolve/configs/config.user.xml to archive.
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
```
