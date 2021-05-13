From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergo: 4.0.9 -> 4.0.10
Date: Thu, 13 May 2021 10:31:45 +0000
Message-ID: <122809.c840470446@nixpkgs.nixlore.dev>
In-Reply-To: <122809@nixpkgs.nixlore.dev>
References: <122809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122809#issuecomment-840470446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122809` at 15dd18a4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ergo

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/blockchains/ergo/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122809` at 15dd18a4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ergo
