From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.5.20 -> 1.5.21
Date: Tue, 20 Jul 2021 07:31:56 +0000
Message-ID: <130718.c883164985@nixpkgs.nixlore.dev>
In-Reply-To: <130718@nixpkgs.nixlore.dev>
References: <130718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130718#issuecomment-883164985
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130718` at 0d70345e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kotlin

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/kotlin/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130718` at 0d70345e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kotlin
