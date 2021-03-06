From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide (darwin): fix or enable darwin build for many packages (2)
Date: Sat, 06 Mar 2021 19:54:24 +0000
Message-ID: <115051.c792042260@nixpkgs.nixlore.dev>
In-Reply-To: <115051@nixpkgs.nixlore.dev>
References: <115051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115051#issuecomment-792042260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115051` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

18 packages built:

- aespipe
- agedu
- anthy
- boolstuff
- cconv
- clips
- cpptest
- cpputest
- dadadodo
- direvent
- dos2unix
- fanficfare
- libdsk
- loadwatch
- mednafen-server
- pcapfix
- podiff
- vimv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aespipe:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/security/aespipe/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
