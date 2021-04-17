From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootil: unstable-2015-12-17 -> unstable-2019-11-18
Date: Sat, 17 Apr 2021 16:48:06 +0000
Message-ID: <119721.c821852179@nixpkgs.nixlore.dev>
In-Reply-To: <119721@nixpkgs.nixlore.dev>
References: <119721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119721#issuecomment-821852179
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119721` at ce7d5a12 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bootil
- gmad

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/bootil/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
