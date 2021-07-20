From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnix-lsp: 0.1.0 -> unstable-2021-07-18
Date: Tue, 20 Jul 2021 22:47:39 +0000
Message-ID: <130836.c883754664@nixpkgs.nixlore.dev>
In-Reply-To: <130836@nixpkgs.nixlore.dev>
References: <130836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130836#issuecomment-883754664
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130836` at 4cf708d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rnix-lsp

  1 suggestion:

- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/development/tools/rnix-lsp/default.nix:1:3:
```
  |
1 | { callPackage, lib, fetchFromGitHub, rustPlatform }:
  |   ^
```
--------

Result of `nixpkgs-review pr 130836` at 4cf708d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rnix-lsp

  1 suggestion:

- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/development/tools/rnix-lsp/default.nix:1:3:
```
  |
1 | { callPackage, lib, fetchFromGitHub, rustPlatform }:
  |   ^
```
