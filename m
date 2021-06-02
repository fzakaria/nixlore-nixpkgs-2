From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_josm:_17833_=E2=86=92_17919?=
Date: Wed, 02 Jun 2021 22:38:53 +0000
Message-ID: <125428.c853428254@nixpkgs.nixlore.dev>
In-Reply-To: <125428@nixpkgs.nixlore.dev>
References: <125428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125428#issuecomment-853428254
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125428` at cad76c25 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- josm

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/josm/default.nix:31:3:
```
   |
31 |   installPhase =
   |   ^
```
--------

Result of `nixpkgs-review pr 125428` at cad76c25 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- josm
