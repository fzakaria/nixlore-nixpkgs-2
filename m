From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: update all versions to 1.1.21
Date: Tue, 09 Feb 2021 01:05:37 +0000
Message-ID: <112447.c775575404@nixpkgs.nixlore.dev>
In-Reply-To: <112447@nixpkgs.nixlore.dev>
References: <112447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112447#issuecomment-775575404
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112447` at 347c7fb2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- factorio (factorio-experimental)

  2 packages built:

- factorio-demo <https://gist.github.com/6bd5da41bf1a17079270d2f5cd7d6f87>
- factorio-headless <https://gist.github.com/404c861ef481f8af4d5aa338ba539dbb> (factorio-headless-experimental)

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/factorio/default.nix:143:5:
```
    |
143 |     installPhase = ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/factorio/default.nix:197:7:
```
    |
197 |       installPhase = base.installPhase + ''
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/factorio/default.nix:239:7:
```
    |
239 |       installPhase = demo.installPhase + ''
    |       ^
```
