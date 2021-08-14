From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.6 -> 1.14.8
Date: Sat, 14 Aug 2021 20:52:44 +0000
Message-ID: <134020.c898957577@nixpkgs.nixlore.dev>
In-Reply-To: <134020@nixpkgs.nixlore.dev>
References: <134020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134020#issuecomment-898957577
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134020` at ed7b63e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- obs-studio-plugins.obs-ndi
- ring-daemon

  4 packages failed to build:

- amuleDaemon <https://gist.github.com/af3f5c2783e305330ae2e0268227c607>
- liblinphone <https://gist.github.com/59bcb39269938302a7361e076fee6022>
- linphone <https://gist.github.com/41511acc9df6e6d177f777d8455001ab>
- tribler <https://gist.github.com/122a5146fe95ffdedab7f70bff447ab3>

  7 packages skipped due to time constraints:

- libsForQt512.elisa
- libsForQt514.elisa
- libsForQt514.phonon-backend-vlc
- megaglest
- minitube
- obs-studio
- strawberry

  19 packages built successfully:

- amule
- amuleGui
- arcan.arcan
- arcan.xarcan
- gerbera
- gmrender-resurrect
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libupnp
- libvlc
- mediastreamer
- mediastreamer-openh264
- msilbc
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc
- reaper
- vlc (vlc_qt5)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/pupnp/default.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134020` at ed7b63e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ring-daemon

  2 packages failed to build:

- amuleDaemon <https://gist.github.com/6e30a01d3b525888b5c11c0beafe4ad2>
- obs-studio-plugins.obs-ndi <https://gist.github.com/ec30c200402760b3c47f4e33de193d20>

  7 packages skipped due to time constraints:

- amuleGui
- libsForQt512.elisa
- libsForQt514.elisa
- libsForQt514.phonon-backend-vlc
- megaglest
- minitube
- strawberry

  34 packages built successfully:

- amule
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- gerbera
- gmrender-resurrect
- liblinphone
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libupnp
- libvlc
- linphone
- mediastreamer
- mediastreamer-openh264
- msilbc
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc
- reaper
- tribler
- vlc (vlc_qt5)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/pupnp/default.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
