From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: 1.16.0 -> 1.20.2
Date: Sun, 18 Apr 2021 13:34:29 +0000
Message-ID: <119801.c821992543@nixpkgs.nixlore.dev>
In-Reply-To: <119801@nixpkgs.nixlore.dev>
References: <119801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119801#issuecomment-821992543
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119801` at d844469c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sumneko-lua-language-server

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`ninjaFlags` cannot contain spaces, please use `ninjaFlagsArray` in Bash.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:24:3:
```
   |
24 |   ninjaFlags = [
   |   ^
```
--------

Result of `nixpkgs-review pr 119801` at d844469c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sumneko-lua-language-server

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`ninjaFlags` cannot contain spaces, please use `ninjaFlagsArray` in Bash.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:24:3:
```
   |
24 |   ninjaFlags = [
   |   ^
```
