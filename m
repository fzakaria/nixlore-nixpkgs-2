From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.1 -> 1.14.2
Date: Wed, 24 Mar 2021 17:17:05 +0000
Message-ID: <117484.c806009249@nixpkgs.nixlore.dev>
In-Reply-To: <117484@nixpkgs.nixlore.dev>
References: <117484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117484#issuecomment-806009249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117484` at 2716544c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 117484` at 2716544c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

- obs-ndi <https://gist.github.com/bffb5e1314ede1077acb8309dbc36c6c>

  3 packages skipped due to time constraints:

- reaper
- strawberry
- vlc (vlc_qt5)

  23 packages built successfully:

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
- megaglest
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
