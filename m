From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.2.21 -> 1.3
Date: Tue, 20 Jul 2021 20:41:25 +0000
Message-ID: <130825.c883694512@nixpkgs.nixlore.dev>
In-Reply-To: <130825@nixpkgs.nixlore.dev>
References: <130825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130825#issuecomment-883694512
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130825` at b3d13e03 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- perl530Packages.DBDsybase

  1 package failed to build:

- pgloader <https://gist.github.com/96bd8f5ca805d642e358e69054974a26>

  10 packages built successfully:

- check-mssql-health
- freetds
- perl532Packages.DBDsybase
- php74Extensions.pdo_dblib
- php80Extensions.pdo_dblib
- postgresqlPackages.tds_fdw (postgresql11Packages.tds_fdw)
- rubyPackages.tiny_tds (rubyPackages_2_7.tiny_tds)
- rubyPackages_2_6.tiny_tds
- rubyPackages_3_0.tiny_tds
- sqsh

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
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130825` at b3d13e03 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- perl530Packages.DBDsybase

  1 package failed to build:

- pgloader <https://gist.github.com/f67be92e7f9e026aaccb5c205a0434ca>

  7 packages built successfully:

- freetds
- perl532Packages.DBDsybase
- postgresqlPackages.tds_fdw (postgresql11Packages.tds_fdw)
- rubyPackages.tiny_tds (rubyPackages_2_7.tiny_tds)
- rubyPackages_2_6.tiny_tds
- rubyPackages_3_0.tiny_tds
- sqsh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
