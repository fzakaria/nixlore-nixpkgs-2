From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 1.1.0 -> 1.2.0
Date: Mon, 05 Apr 2021 12:40:04 +0000
Message-ID: <118589.c813372770@nixpkgs.nixlore.dev>
In-Reply-To: <118589@nixpkgs.nixlore.dev>
References: <118589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118589#issuecomment-813372770
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118589` at 6f82e0d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  494 packages marked as broken and skipped:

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

- gupnp-igd <https://gist.github.com/139a3d10250ddef447d9f53609ff3646>

  4115 packages skipped due to time constraints:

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

  24 packages built successfully:

- SDL2
- SDL2_image
- SDL2_ttf
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- clickclack
- fff
- genymotion
- gnome3.gnome-desktop (gnome3.gnome_desktop)
- gtk3 (gnome3.gtk ,gtk3-x11)
- gssdp
- gtkspell3
- gupnp
- libappindicator (libappindicator-gtk3)
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libwnck3
- libxkbcommon (libxkbcommon_8)
- openconnect (openconnect_gnutls)
- qrencode
- smpeg2
- stoken
- usbview
- xdotool

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
