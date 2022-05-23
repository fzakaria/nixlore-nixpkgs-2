From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monado: 21.0.0 -> unstable-2022-05-28
Date: Mon, 23 May 2022 06:31:29 +0000
Message-ID: <173907.c1134238032@nixpkgs.nixlore.dev>
In-Reply-To: <173907@nixpkgs.nixlore.dev>
References: <173907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173907#issuecomment-1134238032
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 173907` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- monado

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

monado:

got build log for '/nix/store/kk211xnr7cvidw8h7phb3nl3c2d9hsnb-monado-21.0.0+date=2022-05-21' from 'daemon'
When evaluating attribute ‘monado’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/monado/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
