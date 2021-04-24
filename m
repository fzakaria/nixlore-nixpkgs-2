From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libupnp: add patch for CVE-2020-13848
Date: Sat, 24 Apr 2021 17:15:33 +0000
Message-ID: <120543.c826124222@nixpkgs.nixlore.dev>
In-Reply-To: <120543@nixpkgs.nixlore.dev>
References: <120543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120543#issuecomment-826124222
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120543` at 85b5413f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libsForQt512.elisa
- obs-linuxbrowser
- obs-ndi
- retroshare
- retroshare06
- ring-daemon

  2 packages failed to build:

- liblinphone <https://gist.github.com/c2760b227f16cdc7c797d3b0203f0da9>
- linphone <https://gist.github.com/3e4791451b10f82efc8c5ab17748739a>

  5 packages skipped due to time constraints:

- amuleGui
- megaglest
- minitube
- strawberry
- vlc (vlc_qt5)

  18 packages built successfully:

- amule
- amuleDaemon
- gmrender-resurrect
- libsForQt5.elisa (kdeApplications.elisa ,libsForQt515.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.elisa
- libsForQt514.phonon-backend-vlc
- libupnp
- libvlc
- mediastreamer
- mediastreamer-openh264
- msilbc
- pympress
- python27Packages.python-vlc
- python37Packages.python-vlc
- python38Packages.python-vlc
- tribler

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/pupnp/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/pupnp/default.nix:16:5:
```
   |
16 |     ./CVE-2020-13848.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120543` at 85b5413f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.elisa
- retroshare
- retroshare06
- ring-daemon

  1 package failed to build:

- obs-ndi <https://gist.github.com/253cc0dd3c63f0cfc99de821d99f51bd>

  4 packages skipped due to time constraints:

- megaglest
- minitube
- strawberry
- vlc (vlc_qt5)

  25 packages built successfully:

- amule
- amuleDaemon
- amuleGui
- gmrender-resurrect
- libsForQt5.elisa (kdeApplications.elisa ,libsForQt515.elisa)
- liblinphone
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.elisa
- libsForQt514.phonon-backend-vlc
- libupnp
- libvlc
- linphone
- mediastreamer
- mediastreamer-openh264
- msilbc
- obs-linuxbrowser
- obs-studio
- obs-v4l2sink
- obs-wlrobs
- pympress
- python27Packages.python-vlc
- python37Packages.python-vlc
- python38Packages.python-vlc
- tribler

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/pupnp/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/pupnp/default.nix:16:5:
```
   |
16 |     ./CVE-2020-13848.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
