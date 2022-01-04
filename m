From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64: update bootstrap-files
Date: Tue, 04 Jan 2022 13:54:51 +0000
Message-ID: <151399.c1004830759@nixpkgs.nixlore.dev>
In-Reply-To: <151399@nixpkgs.nixlore.dev>
References: <151399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151399#issuecomment-1004830759
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to help with uploading the new bootstrap tarball!

Great.

> I need:
> 
>     1. The commit hash that was used to generate the bootstrap tools

`c7c997a0662bf88264db52cbc41e67884eb7a1ff`

>     2. The store path of the bootstrap tools

`/nix/store/9y4qnwflnxkjrqnfbzhsjv6zq2r0m48z-stdenv-bootstrap-tools` (from `/nix/store/0azgpcnws27pva4m5spp1kfmmghf40gx-stdenv-bootstrap-tools/nix-support/hydra-build-products`)

>     3. The `sha256sum` of all the `on-server` components, e.g.:

````sh
$ sha256sum /nix/store/9y4qnwflnxkjrqnfbzhsjv6zq2r0m48z-stdenv-bootstrap-tools/on-server/*
0233af99a5bc24555968149150c2ae7ebf64268ce0fedb19afb3ef504050ca2e  /nix/store/9y4qnwflnxkjrqnfbzhsjv6zq2r0m48z-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
9c9eba5f65dfb12b0ee2f97a34bcda159d4e521593c323e70e95dd6b4dbfe49d  /nix/store/9y4qnwflnxkjrqnfbzhsjv6zq2r0m48z-stdenv-bootstrap-tools/on-server/busybox
````
