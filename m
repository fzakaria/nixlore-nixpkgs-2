From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Wed, 15 Jul 2020 14:30:11 +0000
Message-ID: <91084.c658802987@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-658802987
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir any idea how to make the script produced by `streamLayeredImage` work on macOS? I use [nix-community/linuxkit-nix](https://github.com/nix-community/linuxkit-nix) as remote builder to build docker images on macOS by passing `{ system = "x86_64-linux";  }` to `nixpkgs`  (as it's done [here](https://github.com/nix-community/docker-nixpkgs/blob/f90912f967848ca260877535be2e27c7d0f26766/pkgs.nix#L3), but when using `streamLayeredImage` the shebangs of the created python script, and the bash script wrapping it, point at linux versions of python/bash executable so use directly on macOS. Are you aware of any trick I could use to make this work?
