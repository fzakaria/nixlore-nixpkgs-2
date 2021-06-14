From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jquake: init at 1.6.1
Date: Mon, 14 Jun 2021 15:48:25 +0000
Message-ID: <126842.c860792342@nixpkgs.nixlore.dev>
In-Reply-To: <126842@nixpkgs.nixlore.dev>
References: <126842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126842#issuecomment-860792342
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126842` at 268eb5f5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jquake

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/jquake/default.nix:23:3:
```
   |
23 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 126842` at 268eb5f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jquake

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/jquake/default.nix:23:3:
```
   |
23 |   patchPhase = ''
   |   ^
```
