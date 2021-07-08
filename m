From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inklecate: init at 1.0.0
Date: Thu, 08 Jul 2021 04:58:24 +0000
Message-ID: <129591.c876125967@nixpkgs.nixlore.dev>
In-Reply-To: <129591@nixpkgs.nixlore.dev>
References: <129591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129591#issuecomment-876125967
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129591` at 95b6a047 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- inklecate

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/inklecate/default.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 129591` at 95b6a047 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- inklecate

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/inklecate/default.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
