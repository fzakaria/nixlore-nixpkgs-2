From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.8 -> 1.14.10
Date: Tue, 24 Aug 2021 15:15:55 +0000
Message-ID: <135532.c904733423@nixpkgs.nixlore.dev>
In-Reply-To: <135532@nixpkgs.nixlore.dev>
References: <135532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135532#issuecomment-904733423
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135532` at 7a3c7d42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- obs-studio-plugins.obs-ndi
- ring-daemon

  2 packages failed to build:

- amuleDaemon <https://gist.github.com/1ddd9f93661adce31505ea8d66693683>
- tribler <https://gist.github.com/d8fc294ebd3fad01453734eb786e9f66>

  6 packages skipped due to time constraints:

- libsForQt512.elisa
- libsForQt514.elisa
- megaglest
- minitube
- obs-studio
- strawberry

  22 packages built successfully:

- amule
- amuleGui
- arcan.arcan
- arcan.xarcan
- gerbera
- gmrender-resurrect
- liblinphone
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.phonon-backend-vlc
- libupnp
- libvlc
- linphone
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

Result of `nixpkgs-review pr 135532` at 7a3c7d42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ring-daemon

  2 packages failed to build:

- amuleDaemon <https://gist.github.com/96b7bf11a7703e53a040750b23b76d55>
- obs-studio-plugins.obs-ndi <https://gist.github.com/ab6289768bf803cd2a4fb0f215ec8fc2>

  7 packages skipped due to time constraints:

- gerbera
- libsForQt512.elisa
- libsForQt514.elisa
- libsForQt514.phonon-backend-vlc
- megaglest
- minitube
- strawberry

  34 packages built successfully:

- amule
- amuleGui
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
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
