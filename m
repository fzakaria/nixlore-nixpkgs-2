From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Sat, 06 Mar 2021 18:34:09 +0000
Message-ID: <115265.c792011671@nixpkgs.nixlore.dev>
In-Reply-To: <115265@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#issuecomment-792011671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115265` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages built:

- Literate
- cheesecutter
- dmd
- dtools
- dub
- gtkd
- ldc
- lumpy
- onedrive
- rund
- sambamba
- tilix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

Literate:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/literate-programming/Literate/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
