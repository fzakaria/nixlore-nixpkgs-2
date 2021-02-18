From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.6.3 -> 1.6.4
Date: Thu, 18 Feb 2021 05:19:26 +0000
Message-ID: <113548.c781062272@nixpkgs.nixlore.dev>
In-Reply-To: <113548@nixpkgs.nixlore.dev>
References: <113548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113548#issuecomment-781062272
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113548` at e9f1bcbf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zerotierone <https://gist.github.com/3d9f2ca79d0a3cb4603b0ac035f84cd7>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/networking/zerotierone/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/zerotierone/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113548` at e9f1bcbf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zerotierone <https://gist.github.com/b258e118d87c33d3a6ffcfb1dba52512>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/networking/zerotierone/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/zerotierone/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
