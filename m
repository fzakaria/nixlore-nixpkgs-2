From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 01:55:46 +0000
Message-ID: <227560.rc1175936144@nixpkgs.nixlore.dev>
In-Reply-To: <227560.rc1175762563@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.rc1175762563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175936144
X-GitHub-Login: jackyliu16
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

Actually, it is weird, when I was build it's actually facing this kind of issue, the `linux-headers` need is different with the `linuxArch`, but it seems to work fine right now.
