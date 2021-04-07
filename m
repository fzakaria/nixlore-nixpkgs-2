From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 1.2.0 -> 1.2.1
Date: Wed, 07 Apr 2021 22:19:00 +0000
Message-ID: <118754.c815299705@nixpkgs.nixlore.dev>
In-Reply-To: <118754@nixpkgs.nixlore.dev>
References: <118754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118754#issuecomment-815299705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118754` at d9da362d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  531 packages marked as broken and skipped:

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

- gupnp-igd <https://gist.github.com/2586d559c746a5d8a8e2636a434a647d>

  4090 packages skipped due to time constraints:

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

  22 packages built successfully:

- SDL2
- SDL2_image
- SDL2_ttf
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- clickclack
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
