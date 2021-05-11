From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Quick patches
Date: Tue, 11 May 2021 13:46:14 +0000
Message-ID: <122578.c838503795@nixpkgs.nixlore.dev>
In-Reply-To: <122578@nixpkgs.nixlore.dev>
References: <122578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122578#issuecomment-838503795
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122578` at 0d2bd739 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  397 packages marked as broken and skipped:

- aldor
- aqemu
- avxsynth
- beret
- blastem
- clickshare-csc1
- dockbarx
- epsxe
- fakenes
- ffmpeg_2
- ...

  2 packages failed to build:

- appleseed <https://gist.github.com/22f1cee041480c09191a52d217d13b3d>
- skribilo <https://gist.github.com/48c91e0e90a35d4ac69295c865314b4d>

  2957 packages skipped due to time constraints:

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

  32 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_ttf
- SDL_image
- SDL_ttf
- autogen
- chromaprint
- eterm
- ffmpeg (ffmpeg_4)
- fluidsynth
- gst_all_1.gst-libav
- guile (guile_2_2)
- guile-lib
- guile-reader
- guile_1_8
- icewm
- kakounePlugins.kakoune-rainbow
- libbs2b
- libcanberra-gtk3
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsamplerate
- libsndfile
- lilv
- lv2
- openal (openalSoft)
- sbc
- slibGuile
- sratom
- twolame

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/guile/2.0.nix:40:3:
```
   |
40 |   buildInputs = [ readline libtool libunistring libffi ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/guile/1.8.nix:47:3:
```
   |
47 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/guile/default.nix:40:3:
```
   |
40 |   buildInputs = [ readline libtool libunistring libffi ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122578` at b4569ffe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  411 packages marked as broken and skipped:

- ams-lv2
- aqemu
- artyFX
- avxsynth
- beret
- betaflight-configurator
- blastem
- bless
- devede
- dockbarx
- ...

  2 packages failed to build:

- appleseed <https://gist.github.com/fd0fad667ea6d872389b90ec7663924c>
- skribilo <https://gist.github.com/5e80780da58b6ecc006566a11f0101cf>

  2134 packages skipped due to time constraints:

- CHOWTapeModel
- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL2_mixer
- SDL2_net
- SDL_Pango
- SDL_gfx
- SDL_gpu
- ...

  31 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_ttf
- SDL_image
- SDL_ttf
- aubio
- autogen
- eterm
- fluidsynth
- guile (guile_2_2)
- guile-lib
- guile-reader
- guile_1_8
- guile_2_0
- icewm
- libao
- libbs2b
- libcanberra-gtk3
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsamplerate
- libsndfile
- lilv
- lv2
- openal (openalSoft)
- qrencode
- sbc
- sratom
- twolame

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
