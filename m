From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add pkgsCross.powernv.linux_latest to tests.cross.sanity
Date: Sat, 29 Jul 2023 00:22:00 +0000
Message-ID: <245970.rc1278185122@nixpkgs.nixlore.dev>
In-Reply-To: <245970.patch.eb12a42282c0@nixpkgs.nixlore.dev>
References: <245970@nixpkgs.nixlore.dev> <245970.patch.eb12a42282c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245970#discussion_r1278185122
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -133,6 +133,7 @@ let
>      pkgs.pkgsMusl.stdenv
>      pkgs.pkgsLLVM.stdenv
>      pkgs.pkgsStatic.bash
> +    pkgs.pkgsCross.powernv.linux_latest

IMO the kernel is too heavy to be here because it takes a massive amount of memory to build, and the kernel is not really “cross sanity”
