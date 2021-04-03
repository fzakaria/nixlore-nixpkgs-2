From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20210302 -> 20210401
Date: Sat, 03 Apr 2021 19:47:50 +0000
Message-ID: <118422.c812916952@nixpkgs.nixlore.dev>
In-Reply-To: <118422@nixpkgs.nixlore.dev>
References: <118422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118422#issuecomment-812916952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118422` at d93aa48c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- papirus-icon-theme
- papirus-maia-icon-theme

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/papirus-icon-theme/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 118422` at d8645cfe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- papirus-icon-theme
- papirus-maia-icon-theme
