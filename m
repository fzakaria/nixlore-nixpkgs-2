From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: Fix path to zopflipng, remove broken check
Date: Sat, 11 Sep 2021 03:37:36 +0000
Message-ID: <137330.c917331613@nixpkgs.nixlore.dev>
In-Reply-To: <137330@nixpkgs.nixlore.dev>
References: <137330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137330#issuecomment-917331613
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137330` at 12d41756 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- noto-fonts-emoji

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/noto-fonts/default.nix:159:5:
```
    |
159 |     installPhase = ''
    |     ^
```
--------

Result of `nixpkgs-review pr 137330` at 12d41756 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- noto-fonts-emoji

  1 package built successfully:

- twitter-color-emoji

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/noto-fonts/default.nix:159:5:
```
    |
159 |     installPhase = ''
    |     ^
```
