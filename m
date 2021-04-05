From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge-fonttools: Install all tools
Date: Mon, 05 Apr 2021 16:37:04 +0000
Message-ID: <118586.c813491408@nixpkgs.nixlore.dev>
In-Reply-To: <118586@nixpkgs.nixlore.dev>
References: <118586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118586#issuecomment-813491408
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118586` at a05508c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  651 packages marked as broken and skipped:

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

  8771 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- OSCAR
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- ...

  46 packages built successfully:

- SDL2
- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- dejavu_fonts
- epoxy
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- freeglut
- gd
- gdk-pixbuf
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- libgudev (gnome3.libgudev)
- tracker (gnome3.tracker)
- harfbuzz
- json-glib
- libGL
- libGLU (mesa_glu)
- libass
- libdevil
- liberation_ttf_v1
- libmanette
- libmbim
- libnotify
- libqrtr-glib
- libva
- libva-minimal
- mesa
- perl532Packages.X11Protocol
- python38Packages.dbus-python
- python38Packages.pycairo
- python38Packages.pygobject3
- python39Packages.fontforge
- tesseract (tesseract3)
- tix
- tk (tk-8_6)
- vulkan-loader
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  2 suggestions:

- warning: unused-argument

Unused argument: `perl`.
Near pkgs/tools/misc/fontforge/default.nix:2:10:
```
  |
2 | , cmake, perl, uthash, pkg-config, gettext
  |          ^
```
- warning: unused-argument

Unused argument: `gettext`.
Near pkgs/tools/misc/fontforge/default.nix:2:36:
```
  |
2 | , cmake, perl, uthash, pkg-config, gettext
  |                                    ^
```
--------

Result of `nixpkgs-review pr 118586` at a05508c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  741 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amule
- ...

  7457 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- OVMF
- OVMF-secureBoot
- R
- SDL
- SDL2
- ...

  38 packages built successfully:

- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- dejavu_fonts
- epoxy
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- gdk-pixbuf
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- libgudev (gnome3.libgudev)
- tracker (gnome3.tracker)
- harfbuzz
- json-glib
- libGLU (mesa_glu)
- libass
- libdevil
- libinput
- libmbim
- libqrtr-glib
- libva
- libva-minimal
- libwacom
- mesa
- python38Packages.dbus-python
- python38Packages.pycairo
- python38Packages.pygobject3
- python39Packages.fontforge
- tix
- tk (tk-8_6)
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  2 suggestions:

- warning: unused-argument

Unused argument: `perl`.
Near pkgs/tools/misc/fontforge/default.nix:2:10:
```
  |
2 | , cmake, perl, uthash, pkg-config, gettext
  |          ^
```
- warning: unused-argument

Unused argument: `gettext`.
Near pkgs/tools/misc/fontforge/default.nix:2:36:
```
  |
2 | , cmake, perl, uthash, pkg-config, gettext
  |                                    ^
```
