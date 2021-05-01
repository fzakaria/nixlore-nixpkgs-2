From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.0.30 -> 8.0.33-53.BETA
Date: Sat, 01 May 2021 09:52:22 +0000
Message-ID: <121378.c830598473@nixpkgs.nixlore.dev>
In-Reply-To: <121378@nixpkgs.nixlore.dev>
References: <121378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121378#issuecomment-830598473
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121378` at f5c91665 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- _1password-gui

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/1password-gui/default.nix:23:3:
```
   |
23 |   installPhase = let
   |   ^
```
