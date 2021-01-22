From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Fri, 22 Jan 2021 03:27:32 +0000
Message-ID: <107214.rc562364986@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r562364986
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -464,34 +475,37 @@ rec {
> [...]
> -    kernelBaseConfig = "defconfig";
> -    kernelExtraConfig = ''
> -      FTRACE n
> -      SERIAL_OF_PLATFORM y
> -    '';
> +    linux-kernel = {
> +      name = "riscv-multiplatform";
> +      Arch = "riscv";

not used anymore
