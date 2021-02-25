From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: init at 0.7.20
Date: Thu, 25 Feb 2021 21:54:06 +0000
Message-ID: <114402.c786253645@nixpkgs.nixlore.dev>
In-Reply-To: <114402@nixpkgs.nixlore.dev>
References: <114402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114402#issuecomment-786253645
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114402` at 741e41ce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- infracost <https://gist.github.com/5886f7be89fb557fb6be83f6d54a0ec6>
- urfave-cli-completion <https://gist.github.com/77e4b86acfc040d3c65c0ccd2fc21cba>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook postInstall`.

Near pkgs/development/libraries/urfave-cli-completion/default.nix:13:3:
```
   |
13 |   installPhase = let
   |   ^
```
- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/libraries/urfave-cli-completion/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchFromGitHub, writeShellScript, urfave-cli-completion_1, urfave-cli-completion_2 }:
  |                ^
```
