From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: 0.32.17 -> 0.33.0
Date: Tue, 11 May 2021 02:07:35 +0000
Message-ID: <122519.c837643473@nixpkgs.nixlore.dev>
In-Reply-To: <122519@nixpkgs.nixlore.dev>
References: <122519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122519#issuecomment-837643473
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122519` at a575c73b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-make

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/rust/cargo-make/default.nix:3:3:
```
  |
3 | , fetchurl
  |   ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/tools/rust/cargo-make/default.nix:4:3:
```
  |
4 | , runCommand
  |   ^
```
--------

Result of `nixpkgs-review pr 122519` at a575c73b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-make
