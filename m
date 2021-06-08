From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal-soft: 1.19.1 -> 1.21.1
Date: Tue, 08 Jun 2021 10:43:07 +0000
Message-ID: <126184.c856656569@nixpkgs.nixlore.dev>
In-Reply-To: <126184@nixpkgs.nixlore.dev>
References: <126184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126184#issuecomment-856656569
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126184` at 9c1cb88c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- attract-mode
- odpdown
- openrw
- termplay
- yaxg

  4 packages failed to build:

- fakenes <https://gist.github.com/efe698bf7a1bb55c8e2bb00a338b632f>
- fluxus <https://gist.github.com/d6ae6dc0d8212d80b326187d9c5bbea5>
- python38Packages.skytemple-ssb-debugger <https://gist.github.com/66b60528f5aaa0680901a62395b311f9>
- tremulous <https://gist.github.com/2306ca17d0528081061319a930c31ca6>

  597 packages skipped due to time constraints:

- EmptyEpsilon
- MIDIVisualizer
- _90secondportraits
- adapta-gtk-theme
- allegro5
- almanah
- alure2
- andyetitmoves
- ankisyncd
- apostrophe
- ...

  59 packages built successfully:

- allegro (allegro4)
- alure
- anki
- antsimulator
- brasero
- brasero-original
- bucklespring (bucklespring-x11)
- bucklespring-libinput
- dumb
- dwarf-fortress-packages.dwarf-fortress-original
- farstream
- freealut
- gmrender-resurrect
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-plugins-bad
- libsForQt5.libkdegames (libsForQt515.libkdegames ,plasma5Packages.libkdegames)
- libsForQt514.libkdegames
- lollypop
- mailnag
- minetest (minetestclient_5)
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- openal (openalSoft)
- openarena
- openraPackages.mods.sp
- openxray
- pithos
- python38Packages.py-desmume
- python39Packages.py-desmume
- python39Packages.skytemple-ssb-debugger
- qt-video-wlr
- qutebrowser
- recapp
- sfml
- simplenes
- soldat-unstable
- toxic
- transcribe
- ue4demos.black_jack
- ue4demos.blueprint_examples_demo
- ue4demos.card_game
- ue4demos.effects_cave_demo
- ue4demos.elemental_demo
- ue4demos.landscape_mountains
- ue4demos.matinee_demo
- ue4demos.mobile_temple_demo
- ue4demos.realistic_rendering
- ue4demos.reflections_subway
- ue4demos.scifi_hallway_demo
- ue4demos.shooter_game
- ue4demos.strategy_game
- ue4demos.stylized_demo
- ue4demos.swing_ninja
- ue4demos.tappy_chicken
- ue4demos.vehicle_game
- unigine-valley
- unvanquished

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/openal-soft/default.nix:45:5:
```
   |
45 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
