From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetpu-compiler: init at 15.0
Date: Thu, 24 Jun 2021 01:20:40 +0000
Message-ID: <127909.c867260881@nixpkgs.nixlore.dev>
In-Reply-To: <127909@nixpkgs.nixlore.dev>
References: <127909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127909#issuecomment-867260881
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127909` at 3982f5a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- edgetpu-compiler

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
