From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Mon, 08 Mar 2021 20:44:49 +0000
Message-ID: <112434.c793063701@nixpkgs.nixlore.dev>
In-Reply-To: <112434@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#issuecomment-793063701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112434` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python38Packages.angr: log was empty
- python38Packages.cle: log was empty
- python39Packages.angr: log was empty
- python39Packages.cle: log was empty

2 packages built:

- python38Packages.pyxbe
- python39Packages.pyxbe

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.angr:

warning: unused-argument
Unused argument: `nose`.
Near pkgs/development/python-modules/angr/default.nix:25:3:
```
   |
25 | , nose
   |   ^
```
