From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programmer-calculator: init at 2.1
Date: Fri, 18 Jun 2021 15:48:32 +0000
Message-ID: <127355.c864129724@nixpkgs.nixlore.dev>
In-Reply-To: <127355@nixpkgs.nixlore.dev>
References: <127355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127355#issuecomment-864129724
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127355` at 5151f2cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- programmer-calculator

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/math/programmer-calculator/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
