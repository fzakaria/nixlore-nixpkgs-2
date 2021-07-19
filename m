From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boolector: 3.2.1 -> 3.2.2
Date: Mon, 19 Jul 2021 20:25:09 +0000
Message-ID: <130656.c882836228@nixpkgs.nixlore.dev>
In-Reply-To: <130656@nixpkgs.nixlore.dev>
References: <130656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130656#issuecomment-882836228
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130656` at 95be87d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- boolector
- glasgow (python38Packages.glasgow)
- haskellPackages.crackNum
- haskellPackages.linearEqSolver
- haskellPackages.sbv
- haskellPackages.verifiable-expressions
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python39Packages.glasgow
- python39Packages.nmigen
- python39Packages.nmigen-boards
- python39Packages.nmigen-soc
- symbiyosys

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/science/logic/boolector/default.nix:1:28:
```
  |
1 | { stdenv, fetchFromGitHub, fetchpatch, lib, python3
  |                            ^
```
