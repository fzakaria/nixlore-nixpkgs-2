From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 96.1.349 -> 96.2.350
Date: Wed, 15 Sep 2021 03:11:54 +0000
Message-ID: <137941.c919663868@nixpkgs.nixlore.dev>
In-Reply-To: <137941@nixpkgs.nixlore.dev>
References: <137941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137941#issuecomment-919663868
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137941` at 82510b5a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- the-powder-toy

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/the-powder-toy/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
