From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: buildFlagsArray -> ldflags, tags
Date: Sat, 07 Aug 2021 03:35:29 +0000
Message-ID: <132959.c894598459@nixpkgs.nixlore.dev>
In-Reply-To: <132959@nixpkgs.nixlore.dev>
References: <132959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132959#issuecomment-894598459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132959` at 925b2e4b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- cosign
- influxdb2
- minio
- tailscale
- wal-g

  1 suggestion:

- warning: unused-argument

Unused argument: `buildGoPackage`.
Near pkgs/servers/nosql/influxdb2/default.nix:2:3:
```
  |
2 | , buildGoPackage
  |   ^
```
--------

Result of `nixpkgs-review pr 132959` at 925b2e4b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- cosign
- influxdb2
- minio
- tailscale
- wal-g

  1 suggestion:

- warning: unused-argument

Unused argument: `buildGoPackage`.
Near pkgs/servers/nosql/influxdb2/default.nix:2:3:
```
  |
2 | , buildGoPackage
  |   ^
```
