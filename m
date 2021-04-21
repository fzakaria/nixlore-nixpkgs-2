From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.4 -> 1.14.6
Date: Wed, 21 Apr 2021 16:20:57 +0000
Message-ID: <120060.c824190625@nixpkgs.nixlore.dev>
In-Reply-To: <120060@nixpkgs.nixlore.dev>
References: <120060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120060#issuecomment-824190625
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120060` at fbe05336 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- amuleDaemon
- libsForQt512.elisa
- libsForQt514.elisa
- retroshare
- ring-daemon
- tribler

  1 package failed to build:

- obs-ndi <https://gist.github.com/0a899636223cfe40dbef70a8b23529d4>

  3 packages skipped due to time constraints:

- reaper
- strawberry
- vlc (vlc_qt5)

  26 packages built successfully:

- amule
- amuleGui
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
- obs-multi-rtmp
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
