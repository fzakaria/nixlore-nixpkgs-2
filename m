From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: add erlang to buildInputs
Date: Thu, 13 May 2021 12:55:20 +0000
Message-ID: <122813.c840536120@nixpkgs.nixlore.dev>
In-Reply-To: <122813@nixpkgs.nixlore.dev>
References: <122813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122813#issuecomment-840536120
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122813` at a76b4cac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- erlang-ls

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/beam-modules/erlang-ls/default.nix:16:3:
```
   |
16 |   buildPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/beam-modules/erlang-ls/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/beam-modules/erlang-ls/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
