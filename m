From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: init at 0.10.0
Date: Fri, 19 Mar 2021 08:48:56 +0000
Message-ID: <116751.c802660374@nixpkgs.nixlore.dev>
In-Reply-To: <116751@nixpkgs.nixlore.dev>
References: <116751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116751#issuecomment-802660374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116751` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- trunk

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

trunk:

warning: license-missing
Package is missing a license

Near pkgs/build-support/rust/default.nix:142:3:
```
    |
142 |   meta = {
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
