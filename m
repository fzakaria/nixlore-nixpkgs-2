From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_partman: 4.4.1 -> 4.5.1
Date: Mon, 31 May 2021 00:55:17 +0000
Message-ID: <125007.c851099829@nixpkgs.nixlore.dev>
In-Reply-To: <125007@nixpkgs.nixlore.dev>
References: <125007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125007#issuecomment-851099829
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125007` at 29b52648 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.pg_partman (postgresql11Packages.pg_partman)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pg_partman.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125007` at 29b52648 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.pg_partman (postgresql11Packages.pg_partman)
