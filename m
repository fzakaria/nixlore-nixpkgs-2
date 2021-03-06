From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passphrase2pgp: init at 1.1.0
Date: Sat, 06 Mar 2021 18:22:37 +0000
Message-ID: <115263.c792005687@nixpkgs.nixlore.dev>
In-Reply-To: <115263@nixpkgs.nixlore.dev>
References: <115263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115263#issuecomment-792005687
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115263` at d7cf422f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- passphrase2pgp <https://gist.github.com/a9e577c035e3b4fac49acae500e3cf04>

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

Result of `nixpkgs-review pr 115263` at d7cf422f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- passphrase2pgp <https://gist.github.com/5be215e5ccca29cfbb68365f2d6fd292>

  1 suggestion:

- warning: unused-argument

Unused argument: `pandoc`.
Near pkgs/tools/security/passphrase2pgp/default.nix:1:8:
```
  |
1 | { lib, pandoc, buildGoModule, fetchFromGitHub }:
  |        ^
```
