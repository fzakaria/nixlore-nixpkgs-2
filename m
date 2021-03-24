From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epubcheck: 4.2.4 -> 4.2.5
Date: Wed, 24 Mar 2021 02:23:51 +0000
Message-ID: <117432.c805431285@nixpkgs.nixlore.dev>
In-Reply-To: <117432@nixpkgs.nixlore.dev>
References: <117432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117432#issuecomment-805431285
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117432` at a3c35acb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- epubcheck

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/epubcheck/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 117432` at a3c35acb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- epubcheck

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/epubcheck/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
