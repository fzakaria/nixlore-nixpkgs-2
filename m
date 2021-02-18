From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Thu, 18 Feb 2021 23:14:09 +0000
Message-ID: <107652.c781697041@nixpkgs.nixlore.dev>
In-Reply-To: <107652@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#issuecomment-781697041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107652` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- mathics

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mathics:

URI literals are deprecated.
Near pkgs/applications/science/math/mathics/default.nix:49:18:
```
   |
49 |       homepage = https://mathics.github.io/;
   |                  ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
