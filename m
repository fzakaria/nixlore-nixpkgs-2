From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iniparser: add pkgconfig file
Date: Sat, 13 Mar 2021 07:33:05 +0000
Message-ID: <116146.c797883620@nixpkgs.nixlore.dev>
In-Reply-To: <116146@nixpkgs.nixlore.dev>
References: <116146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116146#issuecomment-797883620
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116146` at c77f71b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- iniparser <https://gist.github.com/5bca0907e15bee76d9b3c30b47a7af3b>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/iniparser/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116146` at c77f71b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- iniparser <https://gist.github.com/978d5e05d79d94f988479f158ea387c9>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/iniparser/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
