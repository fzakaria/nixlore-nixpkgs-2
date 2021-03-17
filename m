From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide (darwin): fix or enable darwin build for many packages (6)
Date: Wed, 17 Mar 2021 22:01:03 +0000
Message-ID: <116600.c801471026@nixpkgs.nixlore.dev>
In-Reply-To: <116600@nixpkgs.nixlore.dev>
References: <116600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116600#issuecomment-801471026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116600` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

13 packages built:

- apparix
- bbe
- bcunit
- catcli
- cdi2iso
- cpcfs
- dejsonlz4
- epstool
- git-fire
- idsk
- ministat
- mpd-mpris
- zdelta

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

apparix:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/apparix/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
