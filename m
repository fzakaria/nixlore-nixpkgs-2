From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redis-desktop-manager: Fix 'missing plugin "xcb"'
Date: Tue, 16 Feb 2021 11:20:22 +0000
Message-ID: <113293.c779771677@nixpkgs.nixlore.dev>
In-Reply-To: <113293@nixpkgs.nixlore.dev>
References: <113293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113293#issuecomment-779771677
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113293` at c062f1c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- redis-desktop-manager <https://gist.github.com/32a35062b05ca3cc15de3ab9ffa266da>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/redis-desktop-manager/default.nix:43:3:
```
   |
43 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/redis-desktop-manager/default.nix:70:3:
```
   |
70 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/redis-desktop-manager/default.nix:79:5:
```
   |
79 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 113293` at c062f1c8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- redis-desktop-manager <https://gist.github.com/fa0200d1826b3b701075b94d649caa96>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/redis-desktop-manager/default.nix:43:3:
```
   |
43 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/redis-desktop-manager/default.nix:70:3:
```
   |
70 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/redis-desktop-manager/default.nix:79:5:
```
   |
79 |     license = licenses.lgpl21;
   |     ^
```
