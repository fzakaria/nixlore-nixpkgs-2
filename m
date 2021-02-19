From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ma1sd: 2.1.1 -> 2.4.0
Date: Fri, 19 Feb 2021 20:31:25 +0000
Message-ID: <113720.c782326041@nixpkgs.nixlore.dev>
In-Reply-To: <113720@nixpkgs.nixlore.dev>
References: <113720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113720#issuecomment-782326041
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113720` at b58f5aa1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ma1sd <https://gist.github.com/f766f29b03069f1f9753b11263d6d189>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/ma1sd/default.nix:47:15:
```
   |
47 |   patches = [ ./0001-gradle.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/ma1sd/default.nix:49:3:
```
   |
49 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/ma1sd/default.nix:57:3:
```
   |
57 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/ma1sd/default.nix:65:5:
```
   |
65 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 113720` at b58f5aa1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ma1sd <https://gist.github.com/12845430049ecc325193871caefb7c3c>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/ma1sd/default.nix:47:15:
```
   |
47 |   patches = [ ./0001-gradle.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/ma1sd/default.nix:49:3:
```
   |
49 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/ma1sd/default.nix:57:3:
```
   |
57 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/ma1sd/default.nix:65:5:
```
   |
65 |     license = licenses.agpl3;
   |     ^
```
