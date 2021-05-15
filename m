From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.344 -> 0.347
Date: Sat, 15 May 2021 10:31:36 +0000
Message-ID: <123079.c841636791@nixpkgs.nixlore.dev>
In-Reply-To: <123079@nixpkgs.nixlore.dev>
References: <123079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123079#issuecomment-841636791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123079` at a33fcd3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  744 packages marked as broken and skipped:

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

  8494 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- ...

  65 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_ttf
- SDL_image
- SDL_ttf
- at-spi2-atk
- at-spi2-core
- avahi
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dnsmasq
- drm_info
- eject (unixtools.eject)
- fluidsynth
- gnome.gnome-desktop (gnome.gnome_desktop)
- gtk3 (gnome.gtk ,gtk3-x11)
- libgudev (gnome.libgudev)
- libsecret (gnome.libsecret)
- tracker (gnome.tracker)
- gnome2.GConf
- gnome2.gnome_vfs
- gnu-efi
- go (go_1_16)
- govers
- gssdp
- gupnp
- gupnp-igd
- gusb
- hexdump (unixtools.hexdump)
- hwdata
- hwloc
- libatasmart
- libinput
- libjack2
- libmanette
- libmbim
- libnice
- libpulseaudio (libpulseaudio-vanilla)
- libudev0-shim
- libwacom
- mdadm (mdadm4)
- mount (unixtools.mount)
- openal (openalSoft)
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pciutils
- pcsclite
- perl532Packages.NetDBus
- polkit
- postgresql (postgresql_11)
- procps
- ps (unixtools.ps)
- python38Packages.dbus-python
- python38Packages.keyring
- python38Packages.pyudev
- screenfetch
- stoken
- udev (systemd)
- util-linux (util-linuxCurses)
- wrapGAppsHook
- wrapGAppsNoGuiHook
- xdg-utils

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/hwdata/default.nix:24:3:
```
   |
24 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 123079` at a33fcd3f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  807 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- amuleDaemon
- aqemu
- ...

  6862 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- R
- ...

  53 packages built successfully:

- SDL
- SDL2
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- at-spi2-atk
- at-spi2-core
- avahi
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dnsmasq
- fluidsynth
- gtk3 (gnome.gtk ,gtk3-x11)
- libgudev (gnome.libgudev)
- libsecret (gnome.libsecret)
- tracker (gnome.tracker)
- gnome2.GConf
- gnu-efi
- gnupg (gnupg22)
- go (go_1_16)
- govers
- gssdp
- gupnp
- gupnp-igd
- gusb
- hwdata
- hwloc
- libatasmart
- libcanberra-gtk3
- libinput
- libjack2
- libmanette
- libmbim
- libpulseaudio (libpulseaudio-vanilla)
- libwacom
- mdadm (mdadm4)
- mount (unixtools.mount)
- openal (openalSoft)
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- pciutils
- pcsclite
- perl532Packages.NetDBus
- pmutils
- polkit
- postgresql (postgresql_11)
- procps
- python38Packages.dbus-python
- python38Packages.pyudev
- stoken
- udev (systemd)
- util-linux (util-linuxCurses)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/hwdata/default.nix:24:3:
```
   |
24 |   meta = {
   |   ^
```
