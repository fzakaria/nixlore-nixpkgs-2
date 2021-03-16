From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Babel: 2.7.0 -> 2.9.0
Date: Tue, 16 Mar 2021 10:12:41 +0000
Message-ID: <115403.c800128959@nixpkgs.nixlore.dev>
In-Reply-To: <115403@nixpkgs.nixlore.dev>
References: <115403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115403#issuecomment-800128959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115403` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python38Packages.Babel
- python39Packages.Babel

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.Babel:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/Babel/default.nix:22:5:
```
   |
22 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
