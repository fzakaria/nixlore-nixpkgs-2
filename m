From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg: modernize
Date: Wed, 28 Jul 2021 10:59:10 +0000
Message-ID: <131530.c888217084@nixpkgs.nixlore.dev>
In-Reply-To: <131530@nixpkgs.nixlore.dev>
References: <131530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131530#issuecomment-888217084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 131530` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- libjpeg_original
- lightworks

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libjpeg_original:

warning: unknown setting 'extra-trusted-public-keys'
When evaluating attribute ‘libjpeg_original’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libjpeg/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
