From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 7.5.4 -> 7.12.1
Date: Mon, 09 Aug 2021 01:33:56 +0000
Message-ID: <133209.c894900956@nixpkgs.nixlore.dev>
In-Reply-To: <133209@nixpkgs.nixlore.dev>
References: <133209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133209#issuecomment-894900956
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133209` at e135fdae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flyway

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/flyway/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 133209` at e135fdae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flyway

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/flyway/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
