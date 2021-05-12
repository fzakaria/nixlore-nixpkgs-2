From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotty: 3.0.0-RC3 -> 3.0.0
Date: Wed, 12 May 2021 19:12:51 +0000
Message-ID: <122753.c840032207@nixpkgs.nixlore.dev>
In-Reply-To: <122753@nixpkgs.nixlore.dev>
References: <122753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122753#issuecomment-840032207
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122753` at ee228b79 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dotty

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala/dotty.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122753` at ee228b79 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dotty

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala/dotty.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
