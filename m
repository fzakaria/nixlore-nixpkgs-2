From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 3.6.2165.36-1 -> 3.7.2218.45-1
Date: Sun, 21 Mar 2021 01:40:27 +0000
Message-ID: <117083.c803497396@nixpkgs.nixlore.dev>
In-Reply-To: <117083@nixpkgs.nixlore.dev>
References: <117083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117083#issuecomment-803497396
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117083` at 46318ab4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vivaldi <https://gist.github.com/71b56dd017a7bdad96d91671c04571a2>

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
