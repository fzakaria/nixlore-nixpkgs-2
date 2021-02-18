From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwt-cli: 3.3.0 -> 4.0.0
Date: Thu, 18 Feb 2021 10:23:34 +0000
Message-ID: <113575.c781241449@nixpkgs.nixlore.dev>
In-Reply-To: <113575@nixpkgs.nixlore.dev>
References: <113575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113575#issuecomment-781241449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113575` at f85d3fb6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jwt-cli <https://gist.github.com/e66a641bb76959ab47490e74af4b27e5>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/security/jwt-cli/default.nix:1:57:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, Security, fetchpatch }:
  |                                                         ^
```
