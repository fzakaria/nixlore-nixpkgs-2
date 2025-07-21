From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Mon, 21 Jul 2025 01:45:19 +0000
Message-ID: <245511.rc2218060534@nixpkgs.nixlore.dev>
In-Reply-To: <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r2218060534
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -198,6 +198,19 @@ in
>      };
>    };
>  
> +  ubootEnvTools = buildUBoot {
> +    defconfig = "tools-only_defconfig";

Since the derivation name is based on the config name, my system ends up with two packages named the same (one for `ubootTools` and another for `ubootEnvTools`). Is there a way to give this one a different name?
