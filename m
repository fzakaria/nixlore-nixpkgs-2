From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zs-apc-spdu-ctl: init at 0.0.2
Date: Wed, 24 Feb 2021 22:31:00 +0000
Message-ID: <114283.c785427934@nixpkgs.nixlore.dev>
In-Reply-To: <114283@nixpkgs.nixlore.dev>
References: <114283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114283#issuecomment-785427934
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114283` at bf41843a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libowlevelzs <https://gist.github.com/9c7ab09fce321765b8467ec86d393d44>
- zs-apc-spdu-ctl <https://gist.github.com/5b74d29bb65ce33809b5440f27f2367d>

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/libowlevelzs/default.nix:18:3:
```
   |
18 |   patchPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/zs-apc-spdu-ctl/default.nix:25:3:
```
   |
25 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114283` at bf41843a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libowlevelzs <https://gist.github.com/931dc74103b495dd94a9c06a1393cc22>
- zs-apc-spdu-ctl <https://gist.github.com/46ae333e3f741d52a5c40ed5386cc6c7>

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/libowlevelzs/default.nix:18:3:
```
   |
18 |   patchPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/zs-apc-spdu-ctl/default.nix:25:3:
```
   |
25 |   patchPhase = ''
   |   ^
```
