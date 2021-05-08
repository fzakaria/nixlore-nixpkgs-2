From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.40.0 -> 0.42.1
Date: Sat, 08 May 2021 02:32:48 +0000
Message-ID: <122139.c834982778@nixpkgs.nixlore.dev>
In-Reply-To: <122139@nixpkgs.nixlore.dev>
References: <122139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122139#issuecomment-834982778
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122139` at 5dab4b0e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- navidrome

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/misc/navidrome/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
