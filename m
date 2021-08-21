From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: 3.1.0 -> 3.2.0
Date: Sat, 21 Aug 2021 06:55:38 +0000
Message-ID: <134991.c903071134@nixpkgs.nixlore.dev>
In-Reply-To: <134991@nixpkgs.nixlore.dev>
References: <134991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134991#issuecomment-903071134
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134991` at 2dca8da8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- engelsystem <https://gist.github.com/4af2fb955a403e41b087243098aa827e>

  1 package built successfully:

- nixos-install-tools

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/web-apps/engelsystem/default.nix:45:5:
```
   |
45 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `enabled`.
Near pkgs/servers/web-apps/engelsystem/default.nix:5:8:
```
  |
5 |     ({ enabled, all }: with all; [ json filter mysqlnd mysqli pdo pdo_mysql ]);
  |        ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/servers/web-apps/engelsystem/default.nix:1:31:
```
  |
1 | { lib, stdenv, fetchzip, php, writeText, nixosTests }:
  |                               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134991` at d1a7a825 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- engelsystem <https://gist.github.com/f575d6bdf3b1773bebe62e5c76e96d1d>

  1 package built successfully:

- nixos-install-tools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
