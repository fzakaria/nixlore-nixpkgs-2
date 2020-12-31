From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qtpbfimageplugin:_2.2_=E2=86=92_2.3?=
Date: Thu, 31 Dec 2020 20:12:42 +0000
Message-ID: <108075.c753083068@nixpkgs.nixlore.dev>
In-Reply-To: <108075@nixpkgs.nixlore.dev>
References: <108075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108075#issuecomment-753083068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108075` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- libsForQt5.qtpbfimageplugin (libsForQt515.qtpbfimageplugin)
- libsForQt512.qtpbfimageplugin
- libsForQt514.qtpbfimageplugin

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libsForQt512.qtpbfimageplugin.log:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qtpbfimageplugin/default.nix:35:5:
```
   |
35 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt514.qtpbfimageplugin.log:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qtpbfimageplugin/default.nix:35:5:
```
   |
35 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

libsForQt5.qtpbfimageplugin.log:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qtpbfimageplugin/default.nix:35:5:
```
   |
35 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
