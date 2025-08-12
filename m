From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: OpenZiti Tunneler
Date: Tue, 12 Aug 2025 17:03:41 +0000
Message-ID: <189696.c3180235988@nixpkgs.nixlore.dev>
In-Reply-To: <189696@nixpkgs.nixlore.dev>
References: <189696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189696#issuecomment-3180235988
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chiming in for ziti support.

Right now it's possible to take the binaries and patch them. As noted, it's possible to build the `ziti` binary from source, but it doesn't do much without the `ziti-edge-tunnel` binary. Building [the edge router](https://github.com/openziti/ziti-sdk-c) is a lot more involved.

[This is my attempt to package it here](https://github.com/andrewzah/nix-configs/blob/master/pkgs/ziti/src.nix), but I eventually gave up and just patched the provided binaries.
