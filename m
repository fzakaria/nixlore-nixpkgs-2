From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix lxd support with ubuntu patches
Date: Fri, 23 Apr 2021 15:42:09 +0000
Message-ID: <120342.c825745399@nixpkgs.nixlore.dev>
In-Reply-To: <120342@nixpkgs.nixlore.dev>
References: <120342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120342#issuecomment-825745399
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120342` at ff30036c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  782 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  10394 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- ...

  53 packages built successfully:

- SDL2
- at-spi2-atk
- at-spi2-core
- avahi
- chromaprint
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome3.dconf ,xfce.dconf)
- dnsmasq
- eject (unixtools.eject)
- epson_201207w
- ffmpeg (ffmpeg_4)
- fluidsynth
- libgudev (gnome3.libgudev)
- tracker (gnome3.tracker)
- hexdump (unixtools.hexdump)
- hidapi
- libatasmart
- libfido2
- libinput
- libjack2
- libmanette
- libmbim
- libpulseaudio (libpulseaudio-vanilla)
- librtlsdr
- libseat
- libudev0-shim
- libusb-compat-0_1
- libusb1
- libwacom
- lvm2
- media-player-info
- more (unixtools.more)
- mount (unixtools.mount)
- openal (openalSoft)
- openssh
- openvpn_learnaddress
- procps
- ps (unixtools.ps)
- python38Packages.dbus-python
- python38Packages.pyudev
- samsung-unified-linux-driver_1_00_36
- udev (systemd)
- systemdMinimal
- umount (unixtools.umount)
- unixtools.col
- unixtools.top
- unixtools.whereis
- unixtools.write
- util-linux (util-linuxCurses)
- wrapGAppsNoGuiHook

  20 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cat' doesn't match anything in file 'src/core/swap.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/plymouth' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/mkswap' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/sulogin' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/modprobe' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/getent' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/os-specific/linux/systemd/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/mkswap' doesn't match anything in file 'src/core/swap.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/lib/systemd/systemd-fsck' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: unused-argument

Unused argument: `lvm2`.
Near pkgs/os-specific/linux/systemd/default.nix:31:3:
```
   |
31 | , lvm2
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/swapon' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'src/core/swap.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/os-specific/linux/systemd/default.nix:514:3:
```
    |
514 |   enableParallelBuilding = true;
    |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/sulogin' doesn't match anything in file 'src/core/swap.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: unused-argument

Unused argument: `e2fsprogs`.
Near pkgs/os-specific/linux/systemd/default.nix:48:3:
```
   |
48 | , e2fsprogs
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/getent' doesn't match anything in file 'src/core/swap.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/os-specific/linux/systemd/default.nix:18:3:
```
   |
18 | , substituteAll
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/swapoff' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cat' doesn't match anything in file 'src/core/mount.c'
Near pkgs/os-specific/linux/systemd/default.nix:526:0:
```
    |
526 |     description = "A system and service manager for Linux";
    | ^
```
