From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.2.1 -> 1.3.0
Date: Tue, 16 Mar 2021 09:34:43 +0000
Message-ID: <116508.c800103229@nixpkgs.nixlore.dev>
In-Reply-To: <116508@nixpkgs.nixlore.dev>
References: <116508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116508#issuecomment-800103229
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116508` at 3a035250 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- bashup-events32 <https://gist.github.com/98fa2bcd6511282a47dcfa13988f0dc0>
- bashup-events44 <https://gist.github.com/313f28b8e62e54beee7e2a5933b029ce>
- bats <https://gist.github.com/e13a3730deabc83cb2a775c134fbcb4f>
- resholve <https://gist.github.com/d19728df8572e8c15fd6d7ba28bf2c63>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/interpreters/bats/default.nix:24:3:
```
   |
24 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/bats/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/interpreters/bats/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116508` at 3a035250 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- bashup-events32 <https://gist.github.com/ce4b20b4a5fb117f72be4682b9ba45e4>
- bashup-events44 <https://gist.github.com/5aab2f57d289b0bb0f5959e007e51ad2>
- bats <https://gist.github.com/757dbdde56455151207689b4ed191694>
- resholve <https://gist.github.com/0f74b522506f027111666a22b7da5429>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/interpreters/bats/default.nix:24:3:
```
   |
24 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/bats/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/interpreters/bats/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
