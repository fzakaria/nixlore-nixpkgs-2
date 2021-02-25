From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdomirror: init at unstable-2021-01-08
Date: Thu, 25 Feb 2021 05:47:28 +0000
Message-ID: <114316.c785630654@nixpkgs.nixlore.dev>
In-Reply-To: <114316@nixpkgs.nixlore.dev>
References: <114316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114316#issuecomment-785630654
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114316` at b6c1dc84 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wdomirror <https://gist.github.com/eb6c154744a0e6aafbe79ce0075114dc>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/wayland/wdomirror/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114316` at b6c1dc84 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wdomirror <https://gist.github.com/a557ad7407a38326622720e539d13e30>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/wayland/wdomirror/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
