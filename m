From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fst: init at 0.4.5
Date: Fri, 05 Mar 2021 23:09:57 +0000
Message-ID: <115214.c791780936@nixpkgs.nixlore.dev>
In-Reply-To: <115214@nixpkgs.nixlore.dev>
References: <115214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115214#issuecomment-791780936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115214` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- fst

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fst:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/text/fst/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
