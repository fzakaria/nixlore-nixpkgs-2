From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideShiboken: enable it for Python2 as well
Date: Thu, 04 Mar 2021 17:47:15 +0000
Message-ID: <115081.c790803935@nixpkgs.nixlore.dev>
In-Reply-To: <115081@nixpkgs.nixlore.dev>
References: <115081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115081#issuecomment-790803935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115081` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- natron

  1 package failed to build and are new build failure:

- fmbt: plain log <https://termbin.com/5uww>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d3a294715696a1750c10c28f7e0a4c3a/raw/index.html>

2 packages built:

- qweechat
- yubikey-neo-manager

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fmbt:

warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/tools/fmbt/default.nix:48:5:
```
   |
48 |     license = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
