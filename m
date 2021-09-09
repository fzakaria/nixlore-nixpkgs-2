From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_auto_failover: 1.6.1 -> 1.6.2
Date: Thu, 09 Sep 2021 13:07:06 +0000
Message-ID: <137179.c916074771@nixpkgs.nixlore.dev>
In-Reply-To: <137179@nixpkgs.nixlore.dev>
References: <137179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137179#issuecomment-916074771
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137179` at 68ed5911 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pg_auto_failover
- postgresql12Packages.pg_auto_failover
- postgresqlPackages.pg_auto_failover (postgresql13Packages.pg_auto_failover)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 137179` at 68ed5911 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pg_auto_failover
- postgresql12Packages.pg_auto_failover
- postgresqlPackages.pg_auto_failover (postgresql13Packages.pg_auto_failover)
