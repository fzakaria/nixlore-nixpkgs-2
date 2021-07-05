From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: 1.15.1 -> 1.16.0
Date: Mon, 05 Jul 2021 16:33:17 +0000
Message-ID: <129330.c874228314@nixpkgs.nixlore.dev>
In-Reply-To: <129330@nixpkgs.nixlore.dev>
References: <129330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129330#issuecomment-874228314
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129330` at 4d8daf40 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  1 package failed to build:

- libsForQt514.kaccounts-integration <https://gist.github.com/cbd1c0af7e13995d0a81b1403b57e231>

  871 packages skipped due to time constraints:

- adapta-gtk-theme
- aerc
- afew
- ajour
- almanah
- alot (python38Packages.alot)
- amarok (amarok-kf5)
- angelfish
- astroid
- balsa
- ...

  35 packages built successfully:

- gpgme
- libblockdev
- libsForQt5.kaccounts-integration (libsForQt515.kaccounts-integration ,plasma5Packages.kaccounts-integration)
- libsForQt5.kactivities (libsForQt515.kactivities ,plasma5Packages.kactivities)
- libsForQt5.kcmutils (libsForQt515.kcmutils ,plasma5Packages.kcmutils)
- libsForQt5.kdeclarative (libsForQt515.kdeclarative ,plasma5Packages.kdeclarative)
- libsForQt5.kded (libsForQt515.kded ,plasma5Packages.kded)
- libsForQt5.kdesignerplugin (libsForQt515.kdesignerplugin ,plasma5Packages.kdesignerplugin)
- libsForQt5.kinit (libsForQt515.kinit ,plasma5Packages.kinit)
- libsForQt5.kio (libsForQt515.kio ,plasma5Packages.kio)
- libsForQt5.knotifyconfig (libsForQt515.knotifyconfig ,plasma5Packages.knotifyconfig)
- libsForQt5.kparts (libsForQt515.kparts ,plasma5Packages.kparts)
- libsForQt5.krunner (libsForQt515.krunner ,plasma5Packages.krunner)
- libsForQt5.ksmtp (libsForQt515.ksmtp ,plasma5Packages.ksmtp)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.kxmlrpcclient (libsForQt515.kxmlrpcclient ,plasma5Packages.kxmlrpcclient)
- libsForQt5.plasma-framework (libsForQt515.plasma-framework ,plasma5Packages.plasma-framework)
- libsForQt5.qgpgme (libsForQt515.qgpgme ,plasma5Packages.qgpgme)
- libsForQt512.qgpgme
- libsForQt514.kactivities
- libsForQt514.kcmutils
- libsForQt514.kdeclarative
- libsForQt514.kdesignerplugin
- libsForQt514.kio
- libsForQt514.knotifyconfig
- libsForQt514.kparts
- libsForQt514.kwallet
- libsForQt514.kxmlrpcclient
- libsForQt514.qgpgme
- nasty
- python38Packages.dulwich
- python38Packages.gpgme
- python39Packages.gpgme
- sheesy-cli
- volume_key

  1 suggestion:

- warning: unused-argument

Unused argument: `file`.
Near pkgs/development/libraries/gpgme/default.nix:3:3:
```
  |
3 | , file, which, ncurses
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
