From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lsd2dsl:_0.5.2_=E2=86=92_0.5.4?=
Date: Wed, 18 Aug 2021 06:11:53 +0000
Message-ID: <134364.c900845588@nixpkgs.nixlore.dev>
In-Reply-To: <134364@nixpkgs.nixlore.dev>
References: <134364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134364#issuecomment-900845588
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134364` at c1f7d027 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- lsd2dsl

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/lsd2dsl/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
