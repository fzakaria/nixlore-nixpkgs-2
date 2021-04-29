From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia: 0.7.3 -> 0.8.4
Date: Thu, 29 Apr 2021 23:08:44 +0000
Message-ID: <121215.c829653604@nixpkgs.nixlore.dev>
In-Reply-To: <121215@nixpkgs.nixlore.dev>
References: <121215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121215#issuecomment-829653604
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121215` at 047c7a8d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kopia

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/tools/backup/kopia/default.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, coreutils }:
  |                                        ^
```
--------

Result of `nixpkgs-review pr 121215` at 047c7a8d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kopia

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/tools/backup/kopia/default.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, coreutils }:
  |                                        ^
```
