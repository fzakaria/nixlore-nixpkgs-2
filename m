From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: 4.1.1 -> 4.3.0
Date: Tue, 09 Mar 2021 01:11:09 +0000
Message-ID: <115463.c793230760@nixpkgs.nixlore.dev>
In-Reply-To: <115463@nixpkgs.nixlore.dev>
References: <115463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115463#issuecomment-793230760
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115463` at a8745c2c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zcash <https://gist.github.com/b4360e9d3a382a4c5e66c6d1e0a3b503>

  1 suggestion:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/applications/blockchains/zcash/default.nix:2:22:
```
  |
2 | , cargo, pkg-config, bash, curl, coreutils, boost174, db62, hexdump, libsodium, libevent
  |                      ^
```
--------

Result of `nixpkgs-review pr 115463` at a8745c2c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zcash <https://gist.github.com/e335f21758e3a666a9e4d21f7d91d852>

  1 suggestion:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/applications/blockchains/zcash/default.nix:2:22:
```
  |
2 | , cargo, pkg-config, bash, curl, coreutils, boost174, db62, hexdump, libsodium, libevent
  |                      ^
```
