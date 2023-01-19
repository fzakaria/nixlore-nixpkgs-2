From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Thu, 19 Jan 2023 09:29:23 +0000
Message-ID: <210812.rc1081004934@nixpkgs.nixlore.dev>
In-Reply-To: <210812.rc1080989976@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev> <210812.rc1080989976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#discussion_r1081004934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -51,7 +51,7 @@ let
>            boot.loader.systemd-boot.enable = true;
>          ''}
>  
> -        boot.initrd.secrets."/etc/secret" = /etc/nixos/secret;
> +        boot.initrd.secrets."/etc/secret" = ./secret;

OK, done in 8d45d82c71b
