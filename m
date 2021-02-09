From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.11-3 -> 0.9.12-3
Date: Tue, 09 Feb 2021 20:00:40 +0000
Message-ID: <112562.c776203846@nixpkgs.nixlore.dev>
In-Reply-To: <112562@nixpkgs.nixlore.dev>
References: <112562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112562#issuecomment-776203846
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112562` at de3bda4a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- _1password-gui <https://gist.github.com/6d5bc8fe350ecb52f3f79dc86b25636d>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/1password-gui/default.nix:29:3:
```
   |
29 |   installPhase = let
   |   ^
```
