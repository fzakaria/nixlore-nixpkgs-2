From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tla-toolbox: 1.7.0 -> 1.7.1
Date: Thu, 11 Mar 2021 19:27:57 +0000
Message-ID: <115917.c796984907@nixpkgs.nixlore.dev>
In-Reply-To: <115917@nixpkgs.nixlore.dev>
References: <115917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115917#issuecomment-796984907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115917` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- tlaplusToolbox

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

tlaplusToolbox:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/logic/tlaplus/toolbox.nix:79:5:
```
   |
79 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
