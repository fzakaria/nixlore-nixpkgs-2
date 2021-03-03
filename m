From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kora-icon-theme: 1.4.1 -> 1.4.2
Date: Wed, 03 Mar 2021 17:18:45 +0000
Message-ID: <115000.c789902648@nixpkgs.nixlore.dev>
In-Reply-To: <115000@nixpkgs.nixlore.dev>
References: <115000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115000#issuecomment-789902648
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115000` at a96298b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kora-icon-theme <https://gist.github.com/6c904ca925d9e39007ab7b9898990852>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/kora-icon-theme/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115000` at a96298b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kora-icon-theme <https://gist.github.com/da67b34332239f34acc798fcf375a9ce>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/kora-icon-theme/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
