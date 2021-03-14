From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkvtoolnix: 53.0.0 -> 55.0.0
Date: Sun, 14 Mar 2021 21:06:13 +0000
Message-ID: <116296.c798979775@nixpkgs.nixlore.dev>
In-Reply-To: <116296@nixpkgs.nixlore.dev>
References: <116296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116296#issuecomment-798979775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116296` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- libsForQt512.elisa
- libsForQt514.elisa

  1 package failed to build and are new build failure:

- obs-ndi: log was empty

30 packages built:

- gerbera
- libebml
- liblinphone
- libmatroska
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.phonon-backend-vlc
- libvlc
- linphone
- mediastreamer
- mediastreamer-openh264
- megaglest
- minitube
- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.convert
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
- strawberry
- tribler
- vlc (vlc_qt5)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gerbera:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/gerbera/default.nix:73:5:
```
   |
73 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
