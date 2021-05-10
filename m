From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build on darwin
Date: Mon, 10 May 2021 19:36:44 +0000
Message-ID: <122475.c837210379@nixpkgs.nixlore.dev>
In-Reply-To: <122475@nixpkgs.nixlore.dev>
References: <122475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122475#issuecomment-837210379
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122475` at 5266288b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  612 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- aqemu
- asymptote
- avxsynth
- belle-sip
- ...

  3642 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- R
- SDL2_gfx
- SDL2_net
- SDL_gpu
- _1oom
- _20kly
- _90secondportraits
- ...

  56 packages built successfully:

- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_ttf
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- appstream-glib
- cdogs-sdl
- clickclack
- czkawka
- devilutionx
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- gssdp
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-ugly
- gtkspell3
- gupnp
- gupnp-igd
- kodelife
- libcanberra-gtk3
- libdbusmenu-gtk3
- libdmapsharing
- libnice
- libproxy
- libva
- libva-minimal
- libwnck3
- mpdevil
- myxer
- networkmanager
- nice-dcv-client
- nxengine-evo
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- prs
- python38Packages.gst-python
- qrencode
- rofi
- sdlpop
- smpeg2
- stoken
- tela-icon-theme
- usbview
- vulkan-loader
- wayland-protocols
- wayland-scanner
- wdomirror
- wl-clipboard
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- yapesdl

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/wayland/default.nix:40:5:
```
   |
40 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/wayland/default.nix:44:5:
```
   |
44 |     ./0002-fix-darwin-build.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 122475` at 5266288b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  576 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ...

  1 package failed to build:

- worldofgoo <https://gist.github.com/8432776859846d32a1a1ad34816568cd>

  4417 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- SDL2_gfx
- SDL2_net
- SDL_gpu
- Sylk
- _1oom
- ...

  64 packages built successfully:

- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_ttf
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- bluejeans-gui
- cdogs-sdl
- clickclack
- czkawka
- devilutionx
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- gnome.zenity
- googleearth
- gssdp
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-ugly
- gtkspell3
- gupnp
- gupnp-igd
- hubstaff
- libappindicator (libappindicator-gtk3)
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libdbusmenu-gtk3
- libdmapsharing
- libindicator (libindicator-gtk3)
- libnice
- libproxy
- libva
- libva-minimal
- libwnck3
- mailspring
- methane
- mpdevil
- myxer
- networkmanager
- nxengine-evo
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- postman
- prs
- python38Packages.gst-python
- qrencode
- rofi
- sdlpop
- smpeg2
- stoken
- sunvox
- upwork
- viber
- vulkan-loader
- wayland-protocols
- wayland-scanner
- wdomirror
- wrapGAppsHook
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- yapesdl

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/wayland/default.nix:40:5:
```
   |
40 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/wayland/default.nix:44:5:
```
   |
44 |     ./0002-fix-darwin-build.patch
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:78:3:
```
   |
78 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_42 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:78:3:
```
   |
78 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_45 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:78:3:
```
   |
78 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
