From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Sun, 27 Nov 2022 10:37:29 +0000
Message-ID: <198963.c1328217426@nixpkgs.nixlore.dev>
In-Reply-To: <198963@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#issuecomment-1328217426
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 198963` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- mgmt: log was empty

1 package built:

- nex

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mgmt:

warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/system/mgmt/default.nix:69:5:
```
   |
69 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `bash`.
Near pkgs/applications/system/mgmt/default.nix:2:3:
```
  |
2 | , bash
  |   ^
```
nex:

got build log for '/nix/store/dvqp804qlqwgsfqvpfafmvk540xjjc1b-nex-unstable-2021-03-30' from 'daemon'
When evaluating attribute ‘nex’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/parsing/nex/default.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
