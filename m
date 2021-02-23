From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql11Packages.timescaledb: 2.0.1 -> 2.0.2
Date: Tue, 23 Feb 2021 11:49:19 +0000
Message-ID: <114109.c784145131@nixpkgs.nixlore.dev>
In-Reply-To: <114109@nixpkgs.nixlore.dev>
References: <114109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114109#issuecomment-784145131
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114109` at c83289c7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postgresqlPackages.timescaledb <https://gist.github.com/69ca16cdce1ec3c8f5bf634572aa46df> (postgresql11Packages.timescaledb)

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/sql/postgresql/ext/timescaledb.nix:28:3:
```
   |
28 |   patchPhase = ''
   |   ^
```
