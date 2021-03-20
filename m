From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtstyleplugins: fix gtk2 background
Date: Sat, 20 Mar 2021 23:49:12 +0000
Message-ID: <112177.c803479860@nixpkgs.nixlore.dev>
In-Reply-To: <112177@nixpkgs.nixlore.dev>
References: <112177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112177#issuecomment-803479860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112177` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixos-test

3 packages built:

- libsForQt5.qtstyleplugins (libsForQt515.qtstyleplugins ,plasma5Packages.qtstyleplugins)
- libsForQt512.qtstyleplugins
- libsForQt514.qtstyleplugins

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libsForQt5.qtstyleplugins:

warning: unclear-gpl
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qtstyleplugins/default.nix:33:5:
```
   |
33 |     license = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
