From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsepol: fix static build
Date: Sun, 02 May 2021 20:10:39 +0000
Message-ID: <121528.c830864862@nixpkgs.nixlore.dev>
In-Reply-To: <121528@nixpkgs.nixlore.dev>
References: <121528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121528#issuecomment-830864862
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121528` at b7a97187 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  798 packages marked as broken and skipped:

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

  11354 packages skipped due to time constraints:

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

  60 packages built successfully:

- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome2.atk ,gnome3.atk)
- avahi
- cairo (gnome2.cairo)
- cups
- dbus
- dbus-glib
- dconf (gnome3.dconf ,xfce.dconf)
- desktop-file-utils
- dnsmasq
- fam (gamin)
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- gdk-pixbuf
- glib (gnome2.glib ,gnome3.glib)
- gnome2.libIDL
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- libgudev (gnome3.libgudev)
- tracker (gnome3.tracker)
- vala (gnome3.vala ,vala_0_48)
- gts
- harfbuzz
- json-glib
- lasem
- libass
- libinput
- libjack2
- libmanette
- libmms
- libnotify
- libqrtr-glib
- libsepol
- libva
- libva-minimal
- libvisual
- libwacom
- libxkbcommon (libxkbcommon_8)
- media-player-info
- perl532Packages.X11Protocol
- procps
- python38Packages.dbus-python
- python38Packages.libselinux
- python38Packages.pycairo
- python38Packages.pygobject3
- python38Packages.pyudev
- shared-mime-info
- udev (systemd)
- vulkan-loader
- wayland-protocols
- wayland-scanner
- wrapGAppsNoGuiHook
- xdg-dbus-proxy
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/libsepol/default.nix:42:5:
```
   |
42 |     license = lib.licenses.gpl2;
   |     ^
```
