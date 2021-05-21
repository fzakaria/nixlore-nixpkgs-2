From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_auto_failover: 1.5.1 -> 1.5.2
Date: Fri, 21 May 2021 03:20:21 +0000
Message-ID: <123856.c845623599@nixpkgs.nixlore.dev>
In-Reply-To: <123856@nixpkgs.nixlore.dev>
References: <123856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123856#issuecomment-845623599
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123856` at 0d8f0cc8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.pg_auto_failover (postgresql11Packages.pg_auto_failover)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
