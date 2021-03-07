From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-local: 3.2.0 -> 3.2.1
Date: Sun, 07 Mar 2021 21:17:01 +0000
Message-ID: <115362.c792354799@nixpkgs.nixlore.dev>
In-Reply-To: <115362@nixpkgs.nixlore.dev>
References: <115362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115362#issuecomment-792354799
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115362` at 2c1133dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mopidy-local <https://gist.github.com/c9070bee7c62329b3ab23b23a879e1a5>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/mopidy/local.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 115362` at 2c1133dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mopidy-local <https://gist.github.com/f2210d74c2ab46d9e4003c46f02ce70c>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/mopidy/local.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
