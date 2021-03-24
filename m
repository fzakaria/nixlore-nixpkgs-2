From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pounce: 2.1p1 -> 2.3
Date: Wed, 24 Mar 2021 17:20:04 +0000
Message-ID: <117487.c806011219@nixpkgs.nixlore.dev>
In-Reply-To: <117487@nixpkgs.nixlore.dev>
References: <117487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117487#issuecomment-806011219
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117487` at 4620bdd5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pounce

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/pounce/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/pounce/default.nix:1:36:
```
  |
1 | { lib, stdenv, libressl, fetchzip, fetchpatch, pkg-config }:
  |                                    ^
```
--------

Result of `nixpkgs-review pr 117487` at 4620bdd5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pounce

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/pounce/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/pounce/default.nix:1:36:
```
  |
1 | { lib, stdenv, libressl, fetchzip, fetchpatch, pkg-config }:
  |                                    ^
```
