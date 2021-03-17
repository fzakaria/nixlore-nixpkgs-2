From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renoise: fix installation
Date: Wed, 17 Mar 2021 10:51:05 +0000
Message-ID: <116605.c800985330@nixpkgs.nixlore.dev>
In-Reply-To: <116605@nixpkgs.nixlore.dev>
References: <116605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116605#issuecomment-800985330
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116605` at e6413d08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- renoise <https://gist.github.com/1833c9e88c43872b2d94220a14af4d2a>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/renoise/default.nix:83:5:
```
   |
83 |     maintainers = [];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/renoise/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
