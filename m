From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: fix missing library paths
Date: Wed, 24 Feb 2021 08:29:48 +0000
Message-ID: <114213.c784901891@nixpkgs.nixlore.dev>
In-Reply-To: <114213@nixpkgs.nixlore.dev>
References: <114213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114213#issuecomment-784901891
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114213` at fe397414 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- teensyduino <https://gist.github.com/acfcf5dbd1b0e8112126a2a0e8f3e7ff>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/arduino/arduino-core/default.nix:133:3:
```
    |
133 |   buildPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/arduino/arduino-core/default.nix:164:3:
```
    |
164 |   installPhase = ''
    |   ^
```
--------

Result of `nixpkgs-review pr 114213` at fe397414 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- teensyduino <https://gist.github.com/895f6d1ac40c7c7b7f3034258b6336dc>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/arduino/arduino-core/default.nix:133:3:
```
    |
133 |   buildPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/arduino/arduino-core/default.nix:164:3:
```
    |
164 |   installPhase = ''
    |   ^
```
