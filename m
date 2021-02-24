From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslink: init at 1.3
Date: Wed, 24 Feb 2021 22:33:38 +0000
Message-ID: <114281.c785429210@nixpkgs.nixlore.dev>
In-Reply-To: <114281@nixpkgs.nixlore.dev>
References: <114281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114281#issuecomment-785429210
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114281` at 2e5fa27d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mslink <https://gist.github.com/14d9036f6e7786759349fd3f9ba437f8>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/mslink/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114281` at 2e5fa27d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mslink <https://gist.github.com/8630a2cf9c74eb58861601c12aee7dd0>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/mslink/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
