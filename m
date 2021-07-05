From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: support wayland
Date: Mon, 05 Jul 2021 22:13:59 +0000
Message-ID: <129367.c874349529@nixpkgs.nixlore.dev>
In-Reply-To: <129367@nixpkgs.nixlore.dev>
References: <129367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129367#issuecomment-874349529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129367` at c3b51a96 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- embree
- embree2
- forge
- luxcorerender

  2 packages failed to build:

- ccextractor <https://gist.github.com/2b5ade3183fb9b5ca2334b12ddbbd1b0>
- vcv-rack <https://gist.github.com/41235b344ddc689fe8e4cdb2daca5836>

  3 packages skipped due to time constraints:

- idrisPackages.glfw
- tev
- tracy

  16 packages built successfully:

- MIDIVisualizer
- glfw (glfw3)
- glfw-wayland
- glslviewer
- goxel
- libsForQt5.mapbox-gl-native (libsForQt515.mapbox-gl-native ,plasma5Packages.mapbox-gl-native)
- libsForQt5.mapbox-gl-qml (libsForQt515.mapbox-gl-qml ,plasma5Packages.mapbox-gl-qml)
- libsForQt512.mapbox-gl-native
- libsForQt512.mapbox-gl-qml
- libsForQt514.mapbox-gl-native
- libsForQt514.mapbox-gl-qml
- pixelnuke
- pure-maps
- raylib
- taisei
- vlang

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129367` at e2d2834b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages skipped due to time constraints:

- blender
- embree2
- forge
- glslviewer
- idrisPackages.glfw
- libsForQt514.mapbox-gl-native
- libsForQt514.mapbox-gl-qml
- luxcorerender
- tev

  18 packages built successfully:

- MIDIVisualizer
- ccextractor
- embree
- glfw (glfw3)
- glfw-wayland
- goxel
- io
- libsForQt5.mapbox-gl-native (libsForQt515.mapbox-gl-native ,plasma5Packages.mapbox-gl-native)
- libsForQt5.mapbox-gl-qml (libsForQt515.mapbox-gl-qml ,plasma5Packages.mapbox-gl-qml)
- libsForQt512.mapbox-gl-native
- libsForQt512.mapbox-gl-qml
- pixelnuke
- pure-maps
- raylib
- taisei
- tracy
- vcv-rack
- vlang

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`cmakeFlags` cannot contain spaces, please use `cmakeFlagsArray` in Bash.

Near pkgs/development/libraries/glfw/3.x.nix:31:3:
```
   |
31 |   cmakeFlags = [
   |   ^
```
