From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.66 -> 1.0.67
Date: Mon, 14 Jun 2021 20:46:40 +0000
Message-ID: <126883.c860980673@nixpkgs.nixlore.dev>
In-Reply-To: <126883@nixpkgs.nixlore.dev>
References: <126883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126883#issuecomment-860980673
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126883` at 60f31916 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bpytop

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/bpytop/default.nix:32:3:
```
   |
32 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 126883` at 60f31916 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bpytop

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/bpytop/default.nix:32:3:
```
   |
32 |   installPhase = ''
   |   ^
```
