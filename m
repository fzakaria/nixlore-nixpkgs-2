From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/boot: add includeDefaultModules option
Date: Sun, 07 Feb 2021 11:15:01 +0000
Message-ID: <111452.rc571599629@nixpkgs.nixlore.dev>
In-Reply-To: <111452.rc571599218@nixpkgs.nixlore.dev>
References: <111452@nixpkgs.nixlore.dev> <111452.rc571599218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111452#discussion_r571599629
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -156,6 +156,16 @@ in
> [...]
>      };
> 
> +    boot.initrd.includeDefaultModules = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        This option, if set, adds a collection of default kernel modules
> +        to `<option>boot.initrd.availableKernelModules</option>` and

Done :+1:
