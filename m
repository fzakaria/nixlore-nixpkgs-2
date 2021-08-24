From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Tue, 24 Aug 2021 21:55:03 +0000
Message-ID: <135284.c905002576@nixpkgs.nixlore.dev>
In-Reply-To: <135284@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#issuecomment-905002576
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135284` at fbe22985 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- weylus

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/weylus/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `ffmpeg`.
Near pkgs/applications/graphics/weylus/default.nix:4:3:
```
  |
4 | , ffmpeg
  |   ^
```
--------

Result of `nixpkgs-review pr 135284` at fbe22985 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nixos-install-tools
