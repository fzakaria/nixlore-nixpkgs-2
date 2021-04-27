From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: 1.2.18 -> 1.2.19
Date: Tue, 27 Apr 2021 05:20:56 +0000
Message-ID: <120813.c827320119@nixpkgs.nixlore.dev>
In-Reply-To: <120813@nixpkgs.nixlore.dev>
References: <120813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120813#issuecomment-827320119
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120813` at 11cc6158 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kanboard

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/kanboard/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
