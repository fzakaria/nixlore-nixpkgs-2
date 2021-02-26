From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Fri, 26 Feb 2021 06:49:54 +0000
Message-ID: <114437.c786450661@nixpkgs.nixlore.dev>
In-Reply-To: <114437@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#issuecomment-786450661
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114437` at 99cfed05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- juno-theme <https://gist.github.com/02a7bee53ec4ca81809f4423ddef4e23>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/juno/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/themes/juno/default.nix:39:5:
```
   |
39 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114437` at 99cfed05 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- juno-theme <https://gist.github.com/d803c11566cf045af9d077df316f61b9>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/juno/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/themes/juno/default.nix:39:5:
```
   |
39 |     license = licenses.gpl3;
   |     ^
```
