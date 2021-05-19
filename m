From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] st: support cross-compilation
Date: Wed, 19 May 2021 20:34:05 +0000
Message-ID: <123722.c844451665@nixpkgs.nixlore.dev>
In-Reply-To: <123722@nixpkgs.nixlore.dev>
References: <123722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123722#issuecomment-844451665
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123722` at bcf322bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- st
- tests.trivial

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/terminal-emulators/st/default.nix:53:3:
```
   |
53 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 123722` at bcf322bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- st
