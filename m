From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgroonga: 2.2.9 -> 2.3.0
Date: Wed, 26 May 2021 10:03:21 +0000
Message-ID: <124469.c848641375@nixpkgs.nixlore.dev>
In-Reply-To: <124469@nixpkgs.nixlore.dev>
References: <124469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124469#issuecomment-848641375
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124469` at 4c85f2cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.pgroonga (postgresql11Packages.pgroonga)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pgroonga.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
