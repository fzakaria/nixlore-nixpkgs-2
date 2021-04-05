From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.2 -> 1.14.4
Date: Mon, 05 Apr 2021 01:05:42 +0000
Message-ID: <118515.c813131887@nixpkgs.nixlore.dev>
In-Reply-To: <118515@nixpkgs.nixlore.dev>
References: <118515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118515#issuecomment-813131887
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118515` at b8fd5b92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- amule
- amuleDaemon
- amuleGui
- liblinphone
- libsForQt512.elisa
- libsForQt514.elisa
- linphone
- obs-ndi
- retroshare
- ring-daemon
- ...

  1 package skipped due to time constraints:

- vlc (vlc_qt5)

  17 packages built successfully:

- gerbera
- gmrender-resurrect
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.phonon-backend-vlc
- libupnp
- libvlc
- mediastreamer
- mediastreamer-openh264
- megaglest
- minitube
- msilbc
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc
- strawberry

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/pupnp/default.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 118515` at b8fd5b92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- amule
- amuleDaemon
- amuleGui
- libsForQt512.elisa
- libsForQt514.elisa
- retroshare
- ring-daemon
- tribler

  1 package failed to build:

- obs-ndi <https://gist.github.com/891fe8a2696a1952fab33292f721e8e9>

  2 packages skipped due to time constraints:

- megaglest
- strawberry

  24 packages built successfully:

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
- minitube
- msilbc
- obs-gstreamer
- obs-move-transition
- obs-studio
- obs-v4l2sink
- obs-wlrobs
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
Please exercise your independent judgement.
