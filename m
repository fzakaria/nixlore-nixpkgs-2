From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-05-17 -> 2021-05-31
Date: Mon, 24 May 2021 21:49:58 +0000
Message-ID: <124296.c847358743@nixpkgs.nixlore.dev>
In-Reply-To: <124296@nixpkgs.nixlore.dev>
References: <124296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124296#issuecomment-847358743
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124296` at 3f1f10f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- rust-analyzer
- rust-analyzer-unwrapped
- vscode-extensions.matklad.rust-analyzer

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/rust/rust-analyzer/default.nix:1:68:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, cmake, fetchpatch
  |                                                                    ^
```
--------

Result of `nixpkgs-review pr 124296` at 3f1f10f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- rust-analyzer
- rust-analyzer-unwrapped
- vscode-extensions.matklad.rust-analyzer

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/rust/rust-analyzer/default.nix:1:68:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, cmake, fetchpatch
  |                                                                    ^
```
