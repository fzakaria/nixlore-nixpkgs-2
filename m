From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: 2.7.4 -> 2.8.1
Date: Thu, 18 Mar 2021 13:34:11 +0000
Message-ID: <116710.c801930137@nixpkgs.nixlore.dev>
In-Reply-To: <116710@nixpkgs.nixlore.dev>
References: <116710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116710#issuecomment-801930137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116710` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python38Packages.pygments
- python39Packages.pygments

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.pygments:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/Pygments/default.nix:25:5:
```
   |
25 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
