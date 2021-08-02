From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 2.2 -> 2.7
Date: Mon, 02 Aug 2021 03:53:12 +0000
Message-ID: <132378.c890691029@nixpkgs.nixlore.dev>
In-Reply-To: <132378@nixpkgs.nixlore.dev>
References: <132378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132378#issuecomment-890691029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132378` at 09dd17ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- disfetch

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/disfetch/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132378` at 09dd17ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- disfetch

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/disfetch/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
