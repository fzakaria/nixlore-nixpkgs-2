From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] flac: fix out of bound reads due to heap buffer overflow
Date: Sun, 09 May 2021 21:15:09 +0000
Message-ID: <122385.c835891742@nixpkgs.nixlore.dev>
In-Reply-To: <122385@nixpkgs.nixlore.dev>
References: <122385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122385#issuecomment-835891742
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122385` at 1fa04962 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  101 packages marked as broken and skipped:

- avxsynth
- beret
- clickshare-csc1
- devilutionx
- digitalbitbox
- easyrpg-player
- epsxe
- fakenes
- faustlive
- foo-yc20
- ...

  1 package failed to build:

- worldofgoo <https://gist.github.com/19ae2a982f9815b48a4b41e4cb0fa379>

  2509 packages skipped due to time constraints:

- EmptyEpsilon
- MMA
- SDL2_gfx
- SDL2_net
- SDL_Pango
- SDL_gfx
- SDL_gpu
- SDL_sound
- SDL_stretch
- Sylk
- ...

  58 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_ttf
- SDL_image
- SDL_mixer
- SDL_net
- SDL_ttf
- abcde
- accuraterip-checksum
- cinelerra
- flac
- fluidsynth
- gsound (gnome3.gsound)
- libsForQt5.frameworkintegration (kdeFrameworks.frameworkintegration ,libsForQt515.frameworkintegration)
- libsForQt5.kactivities (kdeFrameworks.kactivities ,libsForQt515.kactivities)
- libsForQt5.kcmutils (kdeFrameworks.kcmutils ,libsForQt515.kcmutils)
- libsForQt5.kdeclarative (kdeFrameworks.kdeclarative ,libsForQt515.kdeclarative)
- libsForQt5.kdesignerplugin (kdeFrameworks.kdesignerplugin ,libsForQt515.kdesignerplugin)
- libsForQt5.kio (kdeFrameworks.kio ,libsForQt515.kio)
- libsForQt5.knewstuff (kdeFrameworks.knewstuff ,libsForQt515.knewstuff)
- libsForQt5.knotifications (kdeFrameworks.knotifications ,libsForQt515.knotifications)
- libsForQt5.knotifyconfig (kdeFrameworks.knotifyconfig ,libsForQt515.knotifyconfig)
- libsForQt5.kparts (kdeFrameworks.kparts ,libsForQt515.kparts)
- libsForQt5.kwallet (kdeFrameworks.kwallet ,libsForQt515.kwallet)
- libao
- libbs2b
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsForQt5.phonon (libsForQt515.phonon)
- libsForQt512.knotifications
- libsForQt512.kwallet
- libsForQt512.phonon
- libsForQt514.knotifications
- libsForQt514.kwallet
- libsForQt514.phonon
- libsamplerate
- libsndfile
- lilv
- lv2
- nxengine-evo
- openal (openalSoft)
- pcaudiolib
- portaudio
- rtmidi
- rubberband
- sbc
- smpeg
- smpeg2
- sratom
- suil (suil-qt4)
- twolame
- vamp-plugin-sdk
- vorbis-tools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
