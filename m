From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Mon, 08 Mar 2021 20:42:37 +0000
Message-ID: <114436.c793062250@nixpkgs.nixlore.dev>
In-Reply-To: <114436@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#issuecomment-793062250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114436` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- beauty-line-icon-theme

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

beauty-line-icon-theme:

warning: license-missing
Package is missing a license

Near pkgs/data/icons/beauty-line-icon-theme/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
