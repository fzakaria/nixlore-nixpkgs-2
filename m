From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustPhysicalModeling: 2.30.5 -> 2.33.1
Date: Tue, 24 Aug 2021 01:34:20 +0000
Message-ID: <135140.c904249112@nixpkgs.nixlore.dev>
In-Reply-To: <135140@nixpkgs.nixlore.dev>
References: <135140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135140#issuecomment-904249112
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135140` at 1936a4e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- faustPhysicalModeling

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/audio/faustPhysicalModeling/default.nix:15:3:
```
   |
15 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/faustPhysicalModeling/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
