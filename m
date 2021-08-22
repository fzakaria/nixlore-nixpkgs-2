From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.txtorcon: 20.0.0 -> 21.1.0
Date: Sun, 22 Aug 2021 13:45:10 +0000
Message-ID: <135251.c903271445@nixpkgs.nixlore.dev>
In-Reply-To: <135251@nixpkgs.nixlore.dev>
References: <135251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135251#issuecomment-903271445
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135251` at 16814510 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- gnome-keysign
- magic-wormhole (python39Packages.magic-wormhole)
- python38Packages.magic-wormhole
- python38Packages.txtorcon
- python39Packages.txtorcon
- tahoe-lafs

--------

Result of `nixpkgs-review pr 135251` at 16814510 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- gnome-keysign
- magic-wormhole (python39Packages.magic-wormhole)
- python38Packages.magic-wormhole
- python38Packages.txtorcon
- python39Packages.txtorcon
- tahoe-lafs

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/txtorcon/default.nix:3:10:
```
  |
3 | , GeoIP, isPy27}:
  |          ^
```
