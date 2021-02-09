From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qogir-theme: 2020-11-16 -> 2021-02-09
Date: Tue, 09 Feb 2021 13:11:45 +0000
Message-ID: <112513.c775924818@nixpkgs.nixlore.dev>
In-Reply-To: <112513@nixpkgs.nixlore.dev>
References: <112513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112513#issuecomment-775924818
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112513` at f2e995ed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qogir-theme <https://gist.github.com/4018ac51372d3bd0cac1a1413c276d78>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/qogir/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
