From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flawfinder: init at 2.0.15
Date: Tue, 23 Mar 2021 23:43:03 +0000
Message-ID: <117417.c805353181@nixpkgs.nixlore.dev>
In-Reply-To: <117417@nixpkgs.nixlore.dev>
References: <117417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117417#issuecomment-805353181
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117417` at 90894a7d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flawfinder

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/flawfinder/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/tools/flawfinder/default.nix:3:3:
```
  |
3 | , coreutils
  |   ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/development/tools/flawfinder/default.nix:6:3:
```
  |
6 | , makeWrapper
  |   ^
```
