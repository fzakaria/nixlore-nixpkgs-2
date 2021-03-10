From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (4)
Date: Wed, 10 Mar 2021 22:42:40 +0000
Message-ID: <115756.c796253351@nixpkgs.nixlore.dev>
In-Reply-To: <115756@nixpkgs.nixlore.dev>
References: <115756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115756#issuecomment-796253351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115756` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

21 packages built:

- analog
- coan
- lambda-mod-zsh-theme
- makefile2graph
- midicsv
- mnemonicode
- p910nd
- postsrsd
- python38Packages.tinyobjloader-py
- python39Packages.tinyobjloader-py
- r2mod_cli
- restya-board
- rocm-cmake
- routinator
- swarm
- tidyp
- tinyobjloader
- tllist
- udpt
- utf8cpp
- vcg

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

analog:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/admin/analog/default.nix:33:5:
```
   |
33 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
