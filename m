From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.azure-mgmt-storage: 16.0.0 -> 17.0.0
Date: Sat, 20 Feb 2021 14:31:41 +0000
Message-ID: <113784.c782690421@nixpkgs.nixlore.dev>
In-Reply-To: <113784@nixpkgs.nixlore.dev>
References: <113784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113784#issuecomment-782690421
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113784` at 5c51b3f5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- appdaemon <https://gist.github.com/3ef42f05cece4ac7d14d0b7dde16dbdb>
- azure-cli <https://gist.github.com/2ec7f28d2536b9639c67b0c45394003a>
- python37Packages.azure-mgmt-storage <https://gist.github.com/1abe6be2ab53da3ce0eaccb1ae8e635c>
- python38Packages.azure-mgmt-storage <https://gist.github.com/5698a509a9c3741fc8ecc76d71674586>

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
