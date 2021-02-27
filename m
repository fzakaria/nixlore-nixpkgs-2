From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.9.0 -> unstable-2021-01-14
Date: Sat, 27 Feb 2021 11:21:55 +0000
Message-ID: <114550.c787057792@nixpkgs.nixlore.dev>
In-Reply-To: <114550@nixpkgs.nixlore.dev>
References: <114550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114550#issuecomment-787057792
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114550` at 1e1cfd1d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- exa <https://gist.github.com/a7c64aca5e2a83994bd64e2f6a690457>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/exa/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, rustPlatform, cmake, pandoc, perl, pkg-config, zlib
  |                                 ^
```
