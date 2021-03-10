From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Wed, 10 Mar 2021 23:27:38 +0000
Message-ID: <115843.c796282513@nixpkgs.nixlore.dev>
In-Reply-To: <115843@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#issuecomment-796282513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115843` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- python39Packages.dateparser: https://termbin.com/gl4b

1 package built:

- python38Packages.dateparser

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.dateparser:

warning: unused-argument
Unused argument: `flake8`.
Near pkgs/development/python-modules/dateparser/default.nix:5:3:
```
  |
5 | , flake8
  |   ^
```
