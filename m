From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgroonga: 2.2.8 -> 2.2.9
Date: Sun, 25 Apr 2021 20:07:31 +0000
Message-ID: <120626.c826382317@nixpkgs.nixlore.dev>
In-Reply-To: <120626@nixpkgs.nixlore.dev>
References: <120626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120626#issuecomment-826382317
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120626` at 24c69994 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
