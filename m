From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canta-theme: 2020-05-17 -> 2021-07-06
Date: Tue, 06 Jul 2021 18:38:50 +0000
Message-ID: <129430.c874993765@nixpkgs.nixlore.dev>
In-Reply-To: <129430@nixpkgs.nixlore.dev>
References: <129430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129430#issuecomment-874993765
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129430` at e200a599 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- canta-theme

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/data/themes/canta/default.nix:60:5:
```
   |
60 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/themes/canta/default.nix:46:3:
```
   |
46 |   installPhase = ''
   |   ^
```
