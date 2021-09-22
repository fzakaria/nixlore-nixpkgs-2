From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-storage-file-share: 12.5.0 -> 12.6.0
Date: Wed, 22 Sep 2021 01:56:54 +0000
Message-ID: <138863.c924518868@nixpkgs.nixlore.dev>
In-Reply-To: <138863@nixpkgs.nixlore.dev>
References: <138863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138863#issuecomment-924518868
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138863` at f40e0170 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.azure-storage-file-share
- python39Packages.azure-storage-file-share

  1 suggestion:

- warning: unused-argument

Unused argument: `futures`.
Near pkgs/development/python-modules/azure-storage-file-share/default.nix:10:3:
```
   |
10 | , futures ? null
   |   ^
```
--------

Result of `nixpkgs-review pr 138863` at f40e0170 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.azure-storage-file-share
- python39Packages.azure-storage-file-share

  1 suggestion:

- warning: unused-argument

Unused argument: `futures`.
Near pkgs/development/python-modules/azure-storage-file-share/default.nix:10:3:
```
   |
10 | , futures ? null
   |   ^
```
