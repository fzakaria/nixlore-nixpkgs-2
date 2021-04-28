From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.2.18 -> 1.2.21
Date: Wed, 28 Apr 2021 10:17:33 +0000
Message-ID: <120995.c828338399@nixpkgs.nixlore.dev>
In-Reply-To: <120995@nixpkgs.nixlore.dev>
References: <120995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120995#issuecomment-828338399
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120995` at d47f91c8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- postgresql11Packages.tds_fdw
- postgresqlPackages.tds_fdw

  2 packages failed to build:

- pgloader <https://gist.github.com/df3d8d3745ac8a332e8521cb067ab200>
- sqsh <https://gist.github.com/5591ee3dd6d97a25158fb59c01abdfd5>

  3 packages built successfully:

- freetds
- perl530Packages.DBDsybase
- perl532Packages.DBDsybase

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120995` at d47f91c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- postgresql11Packages.tds_fdw
- postgresqlPackages.tds_fdw

  2 packages failed to build:

- pgloader <https://gist.github.com/c240b2727ed31ab7c1c85123aabb8de5>
- sqsh <https://gist.github.com/28834493374984355730df52546da178>

  10 packages built successfully:

- check-mssql-health
- freetds
- perl530Packages.DBDsybase
- perl532Packages.DBDsybase
- php73Extensions.pdo_dblib
- php74Extensions.pdo_dblib
- php80Extensions.pdo_dblib
- rubyPackages.tiny_tds (rubyPackages_2_6.tiny_tds)
- rubyPackages_2_7.tiny_tds
- rubyPackages_3_0.tiny_tds

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/freetds/default.nix:27:5:
```
   |
27 |     license     = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
