From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: 5.6.1 -> 5.7.1
Date: Wed, 14 Jul 2021 00:41:47 +0000
Message-ID: <130142.c879495796@nixpkgs.nixlore.dev>
In-Reply-To: <130142@nixpkgs.nixlore.dev>
References: <130142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130142#issuecomment-879495796
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130142` at 26a70a63 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- keybase-gui

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/keybase/gui.nix:74:3:
```
   |
74 |   installPhase = ''
   |   ^
```
