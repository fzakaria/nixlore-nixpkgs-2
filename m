From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.1.7 -> 0.1.8
Date: Wed, 08 Sep 2021 03:25:26 +0000
Message-ID: <137053.c914880618@nixpkgs.nixlore.dev>
In-Reply-To: <137053@nixpkgs.nixlore.dev>
References: <137053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137053#issuecomment-914880618
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137053` at 8b5762af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pgvector
- postgresql12Packages.pgvector
- postgresqlPackages.pgvector (postgresql13Packages.pgvector)

--------

Result of `nixpkgs-review pr 137053` at 8b5762af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pgvector
- postgresql12Packages.pgvector
- postgresqlPackages.pgvector (postgresql13Packages.pgvector)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pgvector.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
