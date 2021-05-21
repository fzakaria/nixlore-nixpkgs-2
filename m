From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radarr: 3.1.1.4954 -> 3.2.1.5070
Date: Fri, 21 May 2021 22:17:44 +0000
Message-ID: <123932.c846289918@nixpkgs.nixlore.dev>
In-Reply-To: <123932@nixpkgs.nixlore.dev>
References: <123932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123932#issuecomment-846289918
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123932` at ec09f4b7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- radarr

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/radarr/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 123932` at ec09f4b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- radarr

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/radarr/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
