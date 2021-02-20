From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: 1.11.2 -> 1.16.0
Date: Sat, 20 Feb 2021 17:58:41 +0000
Message-ID: <113803.c782723714@nixpkgs.nixlore.dev>
In-Reply-To: <113803@nixpkgs.nixlore.dev>
References: <113803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113803#issuecomment-782723714
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113803` at 4b1655f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sumneko-lua-language-server <https://gist.github.com/bc7bd7233792439b68915fe33b19bd97>

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`ninjaFlags` cannot contain spaces, please use `ninjaFlagsArray` in Bash.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:24:3:
```
   |
24 |   ninjaFlags = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113803` at 4b1655f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sumneko-lua-language-server <https://gist.github.com/d6ac00086845d6f0778e424ed1d756fc>

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`ninjaFlags` cannot contain spaces, please use `ninjaFlagsArray` in Bash.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:24:3:
```
   |
24 |   ninjaFlags = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/sumneko-lua-language-server/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
