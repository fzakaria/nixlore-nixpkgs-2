From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.12-3 -> 0.9.13
Date: Mon, 22 Feb 2021 08:18:33 +0000
Message-ID: <113979.c783184772@nixpkgs.nixlore.dev>
In-Reply-To: <113979@nixpkgs.nixlore.dev>
References: <113979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113979#issuecomment-783184772
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113979` at 4997efab run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- _1password-gui <https://gist.github.com/8ecfe28b51f80fecd53c8e9329d489d7>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/1password-gui/default.nix:29:3:
```
   |
29 |   installPhase = let
   |   ^
```
