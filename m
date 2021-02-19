From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.blinker: execute tests
Date: Fri, 19 Feb 2021 18:13:22 +0000
Message-ID: <113693.c782247427@nixpkgs.nixlore.dev>
In-Reply-To: <113693@nixpkgs.nixlore.dev>
References: <113693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113693#issuecomment-782247427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113693` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- python37Packages.blinker
- python38Packages.blinker
- python39Packages.blinker

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.blinker:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/blinker/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.blinker:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/blinker/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.blinker:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/blinker/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
