From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Sun, 04 Apr 2021 19:47:47 +0000
Message-ID: <118479.c813089657@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#issuecomment-813089657
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118479` at d0a5ac03 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  663 packages marked as broken and skipped:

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

  2 packages failed to build:

- linuxPackages.amdgpu-pro <https://gist.github.com/8ca81345510641b8aa15b22a3f2ed7d7> (linuxPackages_5_10.amdgpu-pro)
- ocz-ssd-guru <https://gist.github.com/cf835881cd9669ac15ba2f3328efc236>

  8248 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- OSCAR
- R
- SDL
- SDL2
- SDL2_gfx
- ...

  82 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- cargo
- epoxy
- freeoffice
- gdk-pixbuf
- git
- glpng
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gnome3.gnome-session-ctl
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- gtk3 (gnome3.gtk ,gtk3-x11)
- libgudev (gnome3.libgudev)
- librsvg (gnome3.librsvg)
- tracker (gnome3.tracker)
- harfbuzz
- hipchat
- iconnamingutils
- json-glib
- kisslicer
- lasem
- libGL
- libGLU (mesa_glu)
- libass
- libdevil
- libinput
- libmanette
- libnotify
- libqrtr-glib
- libva
- libwacom
- openconnect (openconnect_gnutls)
- python38Packages.GitPython
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.arrow
- python38Packages.brotlipy
- python38Packages.construct
- python38Packages.cryptography
- python38Packages.dateparser
- python38Packages.dbus-python
- python38Packages.jeepney
- python38Packages.keyring
- python38Packages.oauthlib
- python38Packages.poetry
- python38Packages.pycairo
- python38Packages.pyftpdlib
- python38Packages.pygobject3
- python38Packages.pyjwt
- python38Packages.pyopenssl
- python38Packages.requests-toolbelt (python38Packages.requests_toolbelt)
- python38Packages.requests_oauthlib
- python38Packages.secretstorage
- python38Packages.service-identity
- python38Packages.trio
- python38Packages.trustme
- python39Packages.GitPython
- python39Packages.aiohttp
- python39Packages.aiohttp-cors
- python39Packages.arrow
- python39Packages.brotlipy
- python39Packages.construct
- python39Packages.cryptography
- python39Packages.dateparser
- python39Packages.jeepney
- python39Packages.pycairo
- python39Packages.pyopenssl
- python39Packages.secretstorage
- python39Packages.service-identity
- python39Packages.trio
- python39Packages.trustme
- scrolls
- softmaker-office
- stoken
- wrapGAppsHook

  11 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gtk/3.x.nix:83:5:
```
   |
83 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:22:5:
```
   |
22 |     ./load-configuration-from-etc.patch
   |     ^
```
- warning: unused-argument

Unused argument: `gmp`.
Near pkgs/development/libraries/gtk/4.x.nix:32:3:
```
   |
32 | , gmp
   |   ^
```
- warning: unused-argument

Unused argument: `x11Support`.
Near pkgs/development/libraries/gtk/3.x.nix:37:3:
```
   |
37 | , x11Support ? stdenv.isLinux
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/libraries/mesa/stubs.nix:14:3:
```
   |
14 |   buildCommand = if stdenv.hostPlatform.isDarwin then ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gtk/3.x.nix:81:5:
```
   |
81 |     ./patches/3.0-immodules.cache.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/sway/default.nix:21:5:
```
   |
21 |     ./sway-config-no-nix-store-references.patch
   |     ^
```
- warning: unused-argument

Unused argument: `gmp`.
Near pkgs/development/libraries/gtk/3.x.nix:31:3:
```
   |
31 | , gmp
   |   ^
```
- warning: unused-argument

Unused argument: `x11Support`.
Near pkgs/development/libraries/gtk/4.x.nix:39:3:
```
   |
39 | , x11Support ? stdenv.isLinux
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/mesa/stubs.nix:14:3:
```
   |
14 |   buildCommand = if stdenv.hostPlatform.isDarwin then ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
