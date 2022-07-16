From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.jupyterlab fails to build under channel nixos 22.05
Date: Sat, 16 Jul 2022 21:52:05 +0000
Message-ID: <181748.c1186302133@nixpkgs.nixlore.dev>
In-Reply-To: <181748@nixpkgs.nixlore.dev>
References: <181748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181748#issuecomment-1186302133
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please help, I don't understand that a package won't build under the current stable nixos channel

Only a subset of nixpkgs is required to build for the channel to move forward. Apparently `python3Packages.jupyterlab` is not in that subset of [release critical packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L90).

Also note that nixpkgs and nixos has different criterias for moving their respective channels forward (AFAIK, `pkgs/top-level/release.nix` and `nixos/release*.nix`), and that only _NixOS_ has a "22.05" branch/channel -- nixpkgs has only the unstable channel.
