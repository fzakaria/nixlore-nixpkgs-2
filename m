From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry-core: 1.0.0 -> 1.0.2
Date: Wed, 03 Mar 2021 14:36:14 +0000
Message-ID: <114970.c789758514@nixpkgs.nixlore.dev>
In-Reply-To: <114970@nixpkgs.nixlore.dev>
References: <114970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114970#issuecomment-789758514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114970` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- python37Packages.poetry-core
- python38Packages.poetry-core
- python39Packages.poetry-core

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.poetry-core:

warning: unused-argument
Unused argument: `isort`.
Near pkgs/development/python-modules/poetry-core/default.nix:4:3:
```
  |
4 | , isort
  |   ^
```
