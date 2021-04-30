From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libksba: 1.5.0 -> 1.5.1
Date: Fri, 30 Apr 2021 20:55:06 +0000
Message-ID: <121302.c830383911@nixpkgs.nixlore.dev>
In-Reply-To: <121302@nixpkgs.nixlore.dev>
References: <121302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121302#issuecomment-830383911
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121302` at 6a2be984 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  787 packages marked as broken and skipped:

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

  10475 packages skipped due to time constraints:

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

  40 packages built successfully:

- SDL
- SDL2
- SDL2_ttf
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
- ffmpeg (ffmpeg_4)
- fluidsynth
- libgudev (gnome3.libgudev)
- libsecret (gnome3.libsecret)
- tracker (gnome3.tracker)
- libdc1394
- libfido2
- libinput
- libjack2
- libksba
- libmanette
- libmbim
- libpulseaudio (libpulseaudio-vanilla)
- libudev0-shim
- libusb1
- libwacom
- lvm2
- media-player-info
- openal (openalSoft)
- openssh
- procps
- python38Packages.dbus-python
- python38Packages.pyudev
- udev (systemd)
- systemdMinimal
- util-linux (util-linuxCurses)
- wrapGAppsNoGuiHook

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libksba/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libksba/default.nix:29:5:
```
   |
29 |     license = licenses.lgpl3;
   |     ^
```
