From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.12-3 -> 0.9.13
Date: Thu, 18 Feb 2021 19:21:36 +0000
Message-ID: <113631.c781578150@nixpkgs.nixlore.dev>
In-Reply-To: <113631@nixpkgs.nixlore.dev>
References: <113631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113631#issuecomment-781578150
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113631` at 690ebc3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- _1password-gui <https://gist.github.com/316b066cdb7c5158bac9b2dde86f56f0>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/1password-gui/default.nix:29:3:
```
   |
29 |   installPhase = let
   |   ^
```
