From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql11Packages.repmgr: 5.1.0 -> 5.2.1
Date: Tue, 09 Mar 2021 17:29:16 +0000
Message-ID: <115554.c794201500@nixpkgs.nixlore.dev>
In-Reply-To: <115554@nixpkgs.nixlore.dev>
References: <115554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115554#issuecomment-794201500
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115554` at 9b3feb4f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postgresqlPackages.repmgr <https://gist.github.com/2f72366dafd25245c81c9a8a61156283> (postgresql11Packages.repmgr)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/repmgr.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
