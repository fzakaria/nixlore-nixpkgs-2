From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ookla-speedtest: init at 1.0.0
Date: Thu, 15 Jul 2021 20:57:56 +0000
Message-ID: <130300.c881008628@nixpkgs.nixlore.dev>
In-Reply-To: <130300@nixpkgs.nixlore.dev>
References: <130300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130300#issuecomment-881008628
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130300` at 6b1d3f62 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ookla-speedtest

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/ookla-speedtest/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130300` at d1b373ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ookla-speedtest

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/ookla-speedtest/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
