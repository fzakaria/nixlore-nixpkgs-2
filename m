From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubidump: deprecate phases
Date: Tue, 20 Jul 2021 10:38:08 +0000
Message-ID: <130749.c883288664@nixpkgs.nixlore.dev>
In-Reply-To: <130749@nixpkgs.nixlore.dev>
References: <130749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130749#issuecomment-883288664
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130749` at 833a6087 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ubidump

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/filesystems/ubidump/default.nix:1:34:
```
  |
1 | { lib, fetchFromGitHub, python3, makeWrapper }:
  |                                  ^
```
--------

Result of `nixpkgs-review pr 130749` at 833a6087 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ubidump

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/filesystems/ubidump/default.nix:1:34:
```
  |
1 | { lib, fetchFromGitHub, python3, makeWrapper }:
  |                                  ^
```
