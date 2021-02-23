From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argus-clients: Fix build, build client tools
Date: Tue, 23 Feb 2021 17:41:02 +0000
Message-ID: <114147.c784378928@nixpkgs.nixlore.dev>
In-Reply-To: <114147@nixpkgs.nixlore.dev>
References: <114147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114147#issuecomment-784378928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114147` at 40d602a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- argus-clients <https://gist.github.com/40be2cc73e67cb57e615348ef6942351>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/argus-clients/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114147` at 40d602a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- argus-clients <https://gist.github.com/5a6b36f8ff6e665b3dbfcc1a84502bcd>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/argus-clients/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
