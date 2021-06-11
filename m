From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Fri, 11 Jun 2021 06:46:34 +0000
Message-ID: <126557.c859322951@nixpkgs.nixlore.dev>
In-Reply-To: <126557@nixpkgs.nixlore.dev>
References: <126557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126557#issuecomment-859322951
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126557` at 179dd1df run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages marked as broken and skipped:

- airtame
- blastem
- clickshare-csc1
- dvd-slideshow
- epsxe
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- grass
- impressive
- jboss
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- odpdown
- openrw
- oven-media-engine
- pcsxr
- pig
- ring-daemon
- spark
- stepmania
- termplay
- tvheadend
- twinkle
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- xsw
- yaxg
- zgv

  3300 packages skipped due to time constraints:

- CHOWTapeModel
- DisnixWebService
- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL2_mixer
- SDL2_net
- SDL_Pango
- SDL_gfx
- ...

  22 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_ttf
- SDL_image
- SDL_ttf
- accuraterip-checksum
- autogen
- fluidsynth
- libao
- libbs2b
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsamplerate
- libsndfile
- openal (openalSoft)
- portaudio
- qrencode
- sbc
- smpeg2
- twolame

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/autogen/default.nix:94:5:
```
   |
94 |     maintainers = [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/misc/autogen/default.nix:23:5:
```
   |
23 |     (dp {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/misc/autogen/default.nix:19:5:
```
   |
19 |     (dp {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/misc/autogen/default.nix:27:5:
```
   |
27 |     (dp {
   |     ^
```
