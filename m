From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: 1.9.4 -> 1.10.1, enable on arm
Date: Thu, 09 Sep 2021 04:06:30 +0000
Message-ID: <137154.c915744868@nixpkgs.nixlore.dev>
In-Reply-To: <137154@nixpkgs.nixlore.dev>
References: <137154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137154#issuecomment-915744868
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137154` at a7081e0f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bandwidth

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/bandwidth/default.nix:45:3:
```
   |
45 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 137154` at a7081e0f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bandwidth

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/bandwidth/default.nix:45:3:
```
   |
45 |   installPhase = ''
   |   ^
```
