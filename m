From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.36 -> 0.38, iwd: 1.11 -> 1.12
Date: Sat, 20 Mar 2021 14:28:52 +0000
Message-ID: <117029.c803362667@nixpkgs.nixlore.dev>
In-Reply-To: <117029@nixpkgs.nixlore.dev>
References: <117029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117029#issuecomment-803362667
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117029` at 759c8a09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- ell <https://gist.github.com/fc5af191fb64098e44431f8e47b1666b>
- iwd <https://gist.github.com/dc311a19c0ee29683400ca884a2d3043>
- modem-manager-gui <https://gist.github.com/427353ddf7224bf7bb28a418bf66f62a>
- ofono <https://gist.github.com/8a28f6e3974a710981621511b9735fe8>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/iwd/default.nix:91:5:
```
   |
91 |     license = licenses.lgpl21;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/os-specific/linux/iwd/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
