From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 3.5.2115.87-1 -> 3.6.2165.36-1
Date: Sat, 13 Feb 2021 17:12:48 +0000
Message-ID: <113017.c778647332@nixpkgs.nixlore.dev>
In-Reply-To: <113017@nixpkgs.nixlore.dev>
References: <113017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113017#issuecomment-778647332
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113017` at b0350cbf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vivaldi <https://gist.github.com/a5cd3f276c12edbb8d46fff1a1858558>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/networking/browsers/vivaldi/default.nix:49:3:
```
   |
49 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/vivaldi/default.nix:64:3:
```
   |
64 |   installPhase = ''
   |   ^
```
