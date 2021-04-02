From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ominisharp-roslyn: 1.37.4 -> 1.37.8
Date: Fri, 02 Apr 2021 16:20:56 +0000
Message-ID: <118328.c812600107@nixpkgs.nixlore.dev>
In-Reply-To: <118328@nixpkgs.nixlore.dev>
References: <118328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118328#issuecomment-812600107
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118328` at 7c2dbb85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- omnisharp-roslyn

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/omnisharp-roslyn/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 118328` at 7c2dbb85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- omnisharp-roslyn

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/omnisharp-roslyn/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
