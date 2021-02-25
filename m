From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.0.2 -> 2.1.0
Date: Thu, 25 Feb 2021 01:41:22 +0000
Message-ID: <114304.c785512830@nixpkgs.nixlore.dev>
In-Reply-To: <114304@nixpkgs.nixlore.dev>
References: <114304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114304#issuecomment-785512830
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114304` at 6a26626f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postgresqlPackages.timescaledb <https://gist.github.com/bae750a00e7e72e2c3458b29aeb214d3> (postgresql11Packages.timescaledb)

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/sql/postgresql/ext/timescaledb.nix:28:3:
```
   |
28 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114304` at 6a26626f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postgresqlPackages.timescaledb <https://gist.github.com/ff2ee5070b635bd3a1bf7365c0c8d85b> (postgresql11Packages.timescaledb)

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/sql/postgresql/ext/timescaledb.nix:28:3:
```
   |
28 |   patchPhase = ''
   |   ^
```
