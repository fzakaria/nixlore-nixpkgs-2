From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gns3-server: fix build error
Date: Thu, 03 Jun 2021 23:59:29 +0000
Message-ID: <125580.c854259952@nixpkgs.nixlore.dev>
In-Reply-To: <125580@nixpkgs.nixlore.dev>
References: <125580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125580#issuecomment-854259952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125580` at 257c221a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gns3-server

  1 suggestion:

- warning: unused-argument

Unused argument: `stable`.
Near pkgs/applications/networking/gns3/server.nix:1:3:
```
  |
1 | { stable, branch, version, sha256Hash, mkOverride, commonOverrides }:
  |   ^
```
--------

Result of `nixpkgs-review pr 125580` at 257c221a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gns3-server

  1 suggestion:

- warning: unused-argument

Unused argument: `stable`.
Near pkgs/applications/networking/gns3/server.nix:1:3:
```
  |
1 | { stable, branch, version, sha256Hash, mkOverride, commonOverrides }:
  |   ^
```
