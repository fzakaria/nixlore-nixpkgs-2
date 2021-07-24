From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji: 2020-09-16-unicode13_1 -> 2.028
Date: Sat, 24 Jul 2021 15:29:47 +0000
Message-ID: <131327.c886068714@nixpkgs.nixlore.dev>
In-Reply-To: <131327@nixpkgs.nixlore.dev>
References: <131327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131327#issuecomment-886068714
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131327` at 47c6e2fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- noto-fonts-emoji

  1 package built successfully:

- twitter-color-emoji

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/noto-fonts/default.nix:151:5:
```
    |
151 |     installPhase = ''
    |     ^
```
--------

Result of `nixpkgs-review pr 131327` at 47c6e2fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- noto-fonts-emoji

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/fonts/noto-fonts/default.nix:151:5:
```
    |
151 |     installPhase = ''
    |     ^
```
