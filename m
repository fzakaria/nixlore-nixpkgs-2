From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logisim: deprecate phases
Date: Wed, 14 Jul 2021 17:03:59 +0000
Message-ID: <130192.c880060064@nixpkgs.nixlore.dev>
In-Reply-To: <130192@nixpkgs.nixlore.dev>
References: <130192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130192#issuecomment-880060064
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130192` at ac75afe2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- logisim

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/logic/logisim/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/logic/logisim/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130192` at ac75afe2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- logisim
