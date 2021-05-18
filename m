From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starspace: fix darwin build
Date: Tue, 18 May 2021 19:26:02 +0000
Message-ID: <123562.c843471547@nixpkgs.nixlore.dev>
In-Reply-To: <123562@nixpkgs.nixlore.dev>
References: <123562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123562#issuecomment-843471547
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123562` at 7c0c956a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- starspace
- tests.trivial

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/machine-learning/starspace/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/science/machine-learning/starspace/default.nix:28:16:
```
   |
28 |     homepage = https://ai.facebook.com/tools/starspace/;
   |                ^
```
