From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.104 -> 2.4.105
Date: Wed, 07 Apr 2021 16:22:29 +0000
Message-ID: <118733.c815047755@nixpkgs.nixlore.dev>
In-Reply-To: <118733@nixpkgs.nixlore.dev>
References: <118733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118733#issuecomment-815047755
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118733` at 91fb2358 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  707 packages marked as broken and skipped:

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

  1 package failed to build:

- linuxPackages.amdgpu-pro <https://gist.github.com/dcb098b185f7f22d73eb6e851ee0ef74> (linuxPackages_5_10.amdgpu-pro)

  8415 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- OSCAR
- R
- SDL
- SDL2_gfx
- SDL2_image
- ...

  37 packages built successfully:

- SDL2
- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- egl-wayland
- epoxy
- freeglut
- gdk-pixbuf
- gl2ps
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- libgudev (gnome3.libgudev)
- tracker (gnome3.tracker)
- harfbuzz
- json-glib
- lasem
- libGL
- libGLU (mesa_glu)
- libass
- libdevil
- libdrm
- libinput
- libmanette
- libmbim
- libnotify
- libqrtr-glib
- libva
- libva-minimal
- libwacom
- mesa
- python38Packages.dbus-python
- python38Packages.pycairo
- python38Packages.pygobject3

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libdrm/default.nix:21:15:
```
   |
21 |   patches = [ ./cross-build-nm-path.patch ];
   |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
