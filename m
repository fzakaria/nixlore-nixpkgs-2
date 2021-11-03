From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Wed, 03 Nov 2021 23:53:47 +0000
Message-ID: <144170.c960302417@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-960302417
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found a similar issue in paths in `.cmake` files:

https://github.com/NixOS/nixpkgs/pull/144561#issuecomment-960296043

* [`bpp-seq`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-seq/default.nix#L22-L28)
* [`bpp-core`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-core/default.nix#L19-L25)
* [`bpp-phyl`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-phyl/default.nix#L23-L24)
* [`bpp-popgen`](https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-popgen/default.nix#L22-L28)

I added these to the issue description.
