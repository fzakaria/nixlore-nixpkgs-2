From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch: 1.8.0 -> 1.8.1
Date: Sat, 01 May 2021 10:04:27 +0000
Message-ID: <121380.c830602225@nixpkgs.nixlore.dev>
In-Reply-To: <121380@nixpkgs.nixlore.dev>
References: <121380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121380#issuecomment-830602225
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121380` at 0a2d3221 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libtorch-bin

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/science/math/libtorch/bin.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
