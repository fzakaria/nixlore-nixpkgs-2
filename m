From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ombi: 4.0.1345 -> 4.0.1430
Date: Sun, 27 Jun 2021 13:19:16 +0000
Message-ID: <128303.c869160476@nixpkgs.nixlore.dev>
In-Reply-To: <128303@nixpkgs.nixlore.dev>
References: <128303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128303#issuecomment-869160476
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128303` at 9ecc9078 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ombi

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/ombi/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 128303` at 9ecc9078 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ombi

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/ombi/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
