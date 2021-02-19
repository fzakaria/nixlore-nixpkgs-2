From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Platform config improvements
Date: Fri, 19 Feb 2021 00:37:49 +0000
Message-ID: <105294.rc578844929@nixpkgs.nixlore.dev>
In-Reply-To: <105294.patch.9918ba2dbaf2@nixpkgs.nixlore.dev>
References: <105294@nixpkgs.nixlore.dev> <105294.patch.9918ba2dbaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105294#discussion_r578844929
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -456,10 +456,9 @@ rec {
>    ## Other
>    ##
>  
> -  riscv-multiplatform = bits: {
> +  riscv-multiplatform = {
>      name = "riscv-multiplatform";
>      kernelArch = "riscv";
> -    bfdEmulation = "elf${bits}lriscv";

@JohnAZoidberg it's based off of this which has the "l", presumably for little endian.
