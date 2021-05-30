From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] Gxplugins-Lv2: 0.8 -> 0.9
Date: Sun, 30 May 2021 02:57:34 +0000
Message-ID: <124937.c850931522@nixpkgs.nixlore.dev>
In-Reply-To: <124937@nixpkgs.nixlore.dev>
References: <124937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124937#issuecomment-850931522
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124937` at 9b98f808 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gxplugins-lv2

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/audio/gxplugins-lv2/default.nix:22:3:
```
   |
22 |   configurePhase = ''
   |   ^
```
