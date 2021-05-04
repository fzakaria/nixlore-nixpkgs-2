From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland{.bin,-scanner}: Add a pkg-config file for cross-compilation
Date: Tue, 04 May 2021 20:01:32 +0000
Message-ID: <121726.c832206443@nixpkgs.nixlore.dev>
In-Reply-To: <121726@nixpkgs.nixlore.dev>
References: <121726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121726#issuecomment-832206443
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121726` at b0621354 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  579 packages marked as broken and skipped:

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

  4463 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- SDL2_gfx
- SDL2_mixer
- SDL2_net
- SDL_gpu
- Sylk
- ...

  34 packages built successfully:

- SDL2
- SDL2_image
- SDL2_ttf
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- chromaprint
- clickclack
- czkawka
- ffmpeg (ffmpeg_4)
- gnome3.gnome-session-ctl
- gtk3 (gnome3.gtk ,gtk3-x11)
- gssdp
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-base
- gupnp
- gupnp-igd
- libva
- libva-minimal
- libxkbcommon (libxkbcommon_8)
- myxer
- nice-dcv-client
- openconnect (openconnect_gnutls)
- postman
- prs
- sdlpop
- stoken
- usbview
- vulkan-loader
- wayland-protocols
- wayland-scanner
- wdomirror
- wrapGAppsHook
- yapesdl

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_45 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:77:3:
```
   |
77 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:77:3:
```
   |
77 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/wayland/default.nix:40:5:
```
   |
40 |     (substituteAll {
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_42 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/wayland/default.nix:77:3:
```
   |
77 |   buildInputs = [
   |   ^
```
