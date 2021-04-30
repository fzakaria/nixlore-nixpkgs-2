From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.1.0 -> 0.1.2
Date: Fri, 30 Apr 2021 18:10:58 +0000
Message-ID: <121300.c830271595@nixpkgs.nixlore.dev>
In-Reply-To: <121300@nixpkgs.nixlore.dev>
References: <121300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121300#issuecomment-830271595
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121300` at d10fbc5b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.pgvector (postgresql11Packages.pgvector)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pgvector.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 121300` at d10fbc5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.pgvector (postgresql11Packages.pgvector)
