From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: 4.3.0 -> 4.4.0
Date: Thu, 15 Apr 2021 22:55:41 +0000
Message-ID: <119579.c820781965@nixpkgs.nixlore.dev>
In-Reply-To: <119579@nixpkgs.nixlore.dev>
References: <119579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119579#issuecomment-820781965
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119579` at 2898828b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zcash

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/blockchains/zcash/default.nix:2:3:
```
  |
2 | , fetchpatch, cargo, pkg-config, curl, coreutils, boost174, db62, hexdump
  |   ^
```
--------

Result of `nixpkgs-review pr 119579` at 49bc5165 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zcash
