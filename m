From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swagger-codegen: 2.4.17 -> 2.4.19
Date: Thu, 25 Mar 2021 01:33:11 +0000
Message-ID: <117544.c806293521@nixpkgs.nixlore.dev>
In-Reply-To: <117544@nixpkgs.nixlore.dev>
References: <117544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117544#issuecomment-806293521
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117544` at e84ca7d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- swagger-codegen

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/swagger-codegen/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
