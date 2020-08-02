From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Add option to control sd image expansion on boot.
Date: Sun, 02 Aug 2020 22:08:16 +0000
Message-ID: <91955.rc464129168@nixpkgs.nixlore.dev>
In-Reply-To: <91955.rc457707796@nixpkgs.nixlore.dev>
References: <91955@nixpkgs.nixlore.dev> <91955.rc457707796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91955#discussion_r464129168
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -203,7 +211,7 @@ in
>        '';
>      }) {};
>  
> -    boot.postBootCommands = ''
> +    boot.postBootCommands = if config.sdImage.expandOnBoot then ''

Done.
