From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize-sops: 2.6.0 -> 3.0.1
Date: Tue, 14 Sep 2021 17:28:57 +0000
Message-ID: <137828.c919363429@nixpkgs.nixlore.dev>
In-Reply-To: <137828@nixpkgs.nixlore.dev>
References: <137828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137828#issuecomment-919363429
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137828` at 7bb9ff49 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kustomize-sops

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:247:5:
```
    |
247 |     installPhase = args.installPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 137828` at 7bb9ff49 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kustomize-sops

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:247:5:
```
    |
247 |     installPhase = args.installPhase or ''
    |     ^
```
