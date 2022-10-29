From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanctl: init at 0.6.4
Date: Sat, 29 Oct 2022 13:51:09 +0000
Message-ID: <198350.c1295842696@nixpkgs.nixlore.dev>
In-Reply-To: <198350@nixpkgs.nixlore.dev>
References: <198350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198350#issuecomment-1295842696
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 198350` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- fanctl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fanctl:

got build log for '/nix/store/m46qn13fgz6rsc1vmyc9f4pfr4hr6pib-fanctl-0.6.4' from 'daemon'
When evaluating attribute ‘fanctl’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/fanctl/default.nix:19:5:
```
   |
19 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/os-specific/linux/fanctl/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitLab, rustPlatform, pkgs }:
  |   ^
```
warning: unused-argument
Unused argument: `pkgs`.
Near pkgs/os-specific/linux/fanctl/default.nix:1:47:
```
  |
1 | { stdenv, lib, fetchFromGitLab, rustPlatform, pkgs }:
  |                                               ^
```
