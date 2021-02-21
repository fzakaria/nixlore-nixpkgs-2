From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: fix substitution bug
Date: Sun, 21 Feb 2021 15:38:27 +0000
Message-ID: <113917.c782877251@nixpkgs.nixlore.dev>
In-Reply-To: <113917@nixpkgs.nixlore.dev>
References: <113917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113917#issuecomment-782877251
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113917` at 8e220056 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- appgate-sdp <https://gist.github.com/360d108d534cf73aea86a732dd12dae0>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/appgate-sdp/default.nix:124:3:
```
    |
124 |   installPhase = ''
    |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/appgate-sdp/default.nix:177:16:
```
    |
177 |     homepage = https://www.appgate.com/support/software-defined-perimeter-support;
    |                ^
```
--------

Result of `nixpkgs-review pr 113917` at 8e220056 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- appgate-sdp <https://gist.github.com/cb452d61592b3907371d7cf6e301209d>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/appgate-sdp/default.nix:124:3:
```
    |
124 |   installPhase = ''
    |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/appgate-sdp/default.nix:177:16:
```
    |
177 |     homepage = https://www.appgate.com/support/software-defined-perimeter-support;
    |                ^
```
