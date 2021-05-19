From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.1.2 -> 0.1.4
Date: Wed, 19 May 2021 03:30:25 +0000
Message-ID: <123614.c843717090@nixpkgs.nixlore.dev>
In-Reply-To: <123614@nixpkgs.nixlore.dev>
References: <123614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123614#issuecomment-843717090
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123614` at dcd14935 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- postgresqlPackages.pgvector (postgresql11Packages.pgvector)
- tests.trivial

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pgvector.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
