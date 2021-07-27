From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add ncurses support
Date: Tue, 27 Jul 2021 05:46:10 +0000
Message-ID: <131639.c887227663@nixpkgs.nixlore.dev>
In-Reply-To: <131639@nixpkgs.nixlore.dev>
References: <131639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131639#issuecomment-887227663
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131639` at 72b73d39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt514.elisa <https://gist.github.com/61e698ef8370a375bf14c620ea80b871>
- obs-studio-plugins.obs-ndi <https://gist.github.com/095b230d4d76d28db53a07ba9f7af9d7>

  2 packages skipped due to time constraints:

- libsForQt512.elisa
- strawberry

  26 packages built successfully:

- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.phonon-backend-vlc
- libvlc
- megaglest
- minitube
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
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

Near pkgs/applications/video/vlc/default.nix:96:3:
```
   |
96 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131639` at 72b73d39 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-ndi

  2 packages failed to build:

- libsForQt514.elisa <https://gist.github.com/5282cb5ed4fdf9977c20f232104224bb>
- tribler <https://gist.github.com/a78145a2bf9857d2341270a6f1422d0c>

  2 packages skipped due to time constraints:

- libsForQt512.elisa
- strawberry

  14 packages built successfully:

- arcan.arcan
- arcan.xarcan
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.phonon-backend-vlc
- libvlc
- megaglest
- minitube
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc
- reaper
- vlc (vlc_qt5)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
