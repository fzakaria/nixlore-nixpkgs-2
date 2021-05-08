From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcd: init at 1.2
Date: Sat, 08 May 2021 04:45:04 +0000
Message-ID: <122153.c835091093@nixpkgs.nixlore.dev>
In-Reply-To: <122153@nixpkgs.nixlore.dev>
References: <122153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122153#issuecomment-835091093
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122153` at 6fe30cff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xcd

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/xcd/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 122153` at 832b9812 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xcd
