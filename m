From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Tue, 16 Mar 2021 13:07:37 +0000
Message-ID: <116460.c800243150@nixpkgs.nixlore.dev>
In-Reply-To: <116460@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#issuecomment-800243150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116460` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- yoda-with-root

  1 package failed to build and already failed to build on hydra master:

- sladeUnstable: log was empty

31 packages built:

- fastnlo
- ftgl
- glpng
- gource
- haskellPackages.FTGL
- hepmc3
- k3d
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.inputstream-adaptive
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- logstalgia
- megaglest
- pianobooster
- python38Packages.hepmc3
- python38Packages.pyftgl
- python39Packages.hepmc3
- python39Packages.pyftgl
- root
- setbfree
- slade
- x42-plugins
- zaz

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fastnlo:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/fastnlo/default.nix:28:5:
```
   |
28 |     license      = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
