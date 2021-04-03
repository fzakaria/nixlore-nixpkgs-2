From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Sat, 03 Apr 2021 16:40:48 +0000
Message-ID: <118411.c812891053@nixpkgs.nixlore.dev>
In-Reply-To: <118411@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#issuecomment-812891053
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118411` at f8c1284e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cpufetch

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/cpufetch/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
