From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Wed, 24 Feb 2021 16:18:12 +0000
Message-ID: <114000.rc582099023@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r582099023
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -110,12 +110,18 @@ in
> [...]
>  
>      boot.initrd.extraUtilsCommands = ''
> -      copy_bin_and_libs ${pkgs.plymouth}/bin/plymouthd
> -      copy_bin_and_libs ${pkgs.plymouth}/bin/plymouth
> +      copy_bin_and_libs ${plymouth}/bin/plymouth
> +      copy_bin_and_libs ${plymouth}/bin/plymouthd
> +
> +      # Check if the actual requested theme is here

:clap:
