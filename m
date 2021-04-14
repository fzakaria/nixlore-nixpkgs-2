From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 05:59:10 +0000
Message-ID: <119388.c819250939@nixpkgs.nixlore.dev>
In-Reply-To: <119388@nixpkgs.nixlore.dev>
References: <119388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119388#issuecomment-819250939
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119388` at cb17590f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.timescaledb (postgresql11Packages.timescaledb)

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/sql/postgresql/ext/timescaledb.nix:28:3:
```
   |
28 |   patchPhase = ''
   |   ^
```
