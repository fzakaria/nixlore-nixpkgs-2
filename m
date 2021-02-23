From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clips: 6.30 -> 6.31; supersedes and closes #109914
Date: Tue, 23 Feb 2021 16:25:15 +0000
Message-ID: <114132.c784326071@nixpkgs.nixlore.dev>
In-Reply-To: <114132@nixpkgs.nixlore.dev>
References: <114132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114132#issuecomment-784326071
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114132` at 4236771f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clips <https://gist.github.com/6e0e76c1a0f591b7398f5a6162ac6a17>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/clips/default.nix:12:3:
```
   |
12 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/clips/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114132` at 4236771f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clips <https://gist.github.com/b998dfb743e3ca18aa4cc59b97e079b6>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/clips/default.nix:12:3:
```
   |
12 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/clips/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
