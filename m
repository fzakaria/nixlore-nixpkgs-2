From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passphrase2pgp: 1.1.0 -> 1.2.0
Date: Sat, 17 Apr 2021 21:12:17 +0000
Message-ID: <119748.c821888364@nixpkgs.nixlore.dev>
In-Reply-To: <119748@nixpkgs.nixlore.dev>
References: <119748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119748#issuecomment-821888364
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119748` at 2006bde8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- passphrase2pgp

  1 suggestion:

- warning: unused-argument

Unused argument: `pandoc`.
Near pkgs/tools/security/passphrase2pgp/default.nix:1:8:
```
  |
1 | { lib, pandoc, buildGoModule, fetchFromGitHub }:
  |        ^
```
--------

Result of `nixpkgs-review pr 119748` at b2ecc94f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- passphrase2pgp
