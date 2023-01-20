From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Bootstrap on RISC-V using gccgo
Date: Fri, 20 Jan 2023 08:34:50 +0000
Message-ID: <211717.rc1082231727@nixpkgs.nixlore.dev>
In-Reply-To: <211717@nixpkgs.nixlore.dev>
References: <211717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211717#discussion_r1082231727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/bootstrap118-gentoo.nix b/pkgs/development/compilers/go/bootstrap118-gentoo.nix
> @@ -0,0 +1,11 @@
> [...]
> +{ callPackage }:
> +callPackage ./binary.nix {
> +  version = "1.18.6";
> +  hashes = {
> +    linux-riscv64 = "sha256-I3M142J1ifK1rUQWe4kgwwMhaKoa2MLc92RjuATGD2c=";
> +  };
> +  urls = {
> +    linux-riscv64 = "https://dev.gentoo.org/~williamh/dist/go-linux-riscv64-bootstrap-1.18.6.tbz";

Long term it would be nice if this would become a package that one can rebuild themself from source and is uploaded to tarballs.nixos.org.
