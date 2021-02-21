From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-fmt: 1.0.0 -> 1.1.0
Date: Sun, 21 Feb 2021 19:04:34 +0000
Message-ID: <113939.c782908253@nixpkgs.nixlore.dev>
In-Reply-To: <113939@nixpkgs.nixlore.dev>
References: <113939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113939#issuecomment-782908253
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113939` at 095f8cec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nixpkgs-fmt <https://gist.github.com/ed78c7e4dc4ebd557b9db8e63df13c5b>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/nix/nixpkgs-fmt/default.nix:1:39:
```
  |
1 | { lib, rustPlatform, fetchFromGitHub, fetchpatch }:
  |                                       ^
```
--------

Result of `nixpkgs-review pr 113939` at 095f8cec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nixpkgs-fmt <https://gist.github.com/1a4ba461bd173049daf3ac3125b41656>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/nix/nixpkgs-fmt/default.nix:1:39:
```
  |
1 | { lib, rustPlatform, fetchFromGitHub, fetchpatch }:
  |                                       ^
```
