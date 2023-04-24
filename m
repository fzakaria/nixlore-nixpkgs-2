From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Mon, 24 Apr 2023 20:41:25 +0000
Message-ID: <227560.rc1175762563@nixpkgs.nixlore.dev>
In-Reply-To: <227560.r1398761474@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.r1398761474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175762563
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -29,13 +29,17 @@ let
>      destination = "/include/byteswap.h";
>    };
>  
> +  linuxArchMapping = {
> +    "loongarch64" = "loongarch";

This should be set in `linuxArch` in lib/systems/default.nix.
