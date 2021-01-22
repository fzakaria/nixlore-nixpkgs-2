From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.11.1 -> 3.0.12
Date: Fri, 22 Jan 2021 01:15:08 +0000
Message-ID: <110379.c765047045@nixpkgs.nixlore.dev>
In-Reply-To: <110379@nixpkgs.nixlore.dev>
References: <110379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110379#issuecomment-765047045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110379` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- libsForQt512.elisa
- libsForQt514.elisa

  1 package failed to build and are new build failure:

- obs-ndi: log was empty

18 packages built:

- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc
- libsForQt514.phonon-backend-vlc
- libvlc
- megaglest
- minitube
- obs-move-transition
- obs-studio
- obs-v4l2sink
- obs-wlrobs
- pympress
- python37Packages.python-vlc
- python38Packages.python-vlc
- python39Packages.python-vlc
- strawberry
- tribler
- vlc (vlc_qt5)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libvlc:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'configure'
```
Please check the offending substituteInPlace for typos or changes in source.

vlc:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'configure'
```
Please check the offending substituteInPlace for typos or changes in source.
