From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {re3,reVC,reLCS}: init at unstable-2021-09-03
Date: Tue, 13 Jul 2021 12:42:31 +0000
Message-ID: <130089.c879053794@nixpkgs.nixlore.dev>
In-Reply-To: <130089@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089#issuecomment-879053794
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130089` at 9037e68e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- embree
- embree2
- forge
- luxcorerender

  2 packages failed to build:

- ccextractor <https://gist.github.com/df8d4b43498edef7c23bb25d627b357f>
- vcv-rack <https://gist.github.com/8317bfeb7f38017ecbea7759910c21dc>

  4 packages skipped due to time constraints:

- MIDIVisualizer
- idrisPackages.glfw
- tev
- tracy

  23 packages built successfully:

- glfw (glfw3)
- glfw-wayland
- glslviewer
- goxel
- librw
- librw-wayland
- libsForQt5.mapbox-gl-native (libsForQt515.mapbox-gl-native ,plasma5Packages.mapbox-gl-native)
- libsForQt5.mapbox-gl-qml (libsForQt515.mapbox-gl-qml ,plasma5Packages.mapbox-gl-qml)
- libsForQt512.mapbox-gl-native
- libsForQt512.mapbox-gl-qml
- libsForQt514.mapbox-gl-native
- libsForQt514.mapbox-gl-qml
- pixelnuke
- pure-maps
- raylib
- re3
- re3-wayland
- relcs
- relcs-wayland
- revc
- revc-wayland
- taisei
- vlang

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130089` at 9037e68e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages skipped due to time constraints:

- blender
- embree2
- forge
- idrisPackages.glfw
- libsForQt514.mapbox-gl-native
- libsForQt514.mapbox-gl-qml
- luxcorerender
- tev
- tracy

  26 packages built successfully:

- MIDIVisualizer
- ccextractor
- embree
- glfw (glfw3)
- glfw-wayland
- glslviewer
- goxel
- io
- librw
- librw-wayland
- libsForQt5.mapbox-gl-native (libsForQt515.mapbox-gl-native ,plasma5Packages.mapbox-gl-native)
- libsForQt5.mapbox-gl-qml (libsForQt515.mapbox-gl-qml ,plasma5Packages.mapbox-gl-qml)
- libsForQt512.mapbox-gl-native
- libsForQt512.mapbox-gl-qml
- pixelnuke
- pure-maps
- raylib
- re3
- re3-wayland
- relcs
- relcs-wayland
- revc
- revc-wayland
- taisei
- vcv-rack
- vlang
