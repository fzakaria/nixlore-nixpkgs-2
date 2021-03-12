From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-network: 17.1.0 -> 18.0.0
Date: Fri, 12 Mar 2021 22:17:21 +0000
Message-ID: <116105.c797788109@nixpkgs.nixlore.dev>
In-Reply-To: <116105@nixpkgs.nixlore.dev>
References: <116105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116105#issuecomment-797788109
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116105` at ebacd3b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- azure-cli <https://gist.github.com/e0dc586a1f2a7036ed32b09321ff0410>
- python38Packages.azure-mgmt-network <https://gist.github.com/d880bce712f069f0f20dc5695db49b9b>

  1 suggestion:

- warning: unused-argument

Unused argument: `azure-mgmt-common`.
Near pkgs/development/python-modules/azure-mgmt-network/default.nix:5:3:
```
  |
5 | , azure-mgmt-common
  |   ^
```
