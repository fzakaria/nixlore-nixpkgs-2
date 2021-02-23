From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: 1.20.4 -> 1.21.0
Date: Tue, 23 Feb 2021 22:18:06 +0000
Message-ID: <114178.c784553321@nixpkgs.nixlore.dev>
In-Reply-To: <114178@nixpkgs.nixlore.dev>
References: <114178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114178#issuecomment-784553321
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114178` at 206b3fe7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tridactyl-native <https://gist.github.com/92bc7ffac4f2f9d0d1154a493f23c3a8>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/networking/tridactyl-native/default.nix:24:3:
```
   |
24 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/tridactyl-native/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
