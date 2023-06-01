From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix systemd boot update logic to be more stable
Date: Thu, 01 Jun 2023 10:44:53 +0000
Message-ID: <235368.rc1212963733@nixpkgs.nixlore.dev>
In-Reply-To: <235368.patch.3c010cd4efc2@nixpkgs.nixlore.dev>
References: <235368@nixpkgs.nixlore.dev> <235368.patch.3c010cd4efc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235368#discussion_r1212963733
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -223,40 +226,37 @@ in {
> [...]
> -        Only enable this option if `systemd-boot` otherwise fails to install, as the
> -        scope or implication of the `--graceful` option may change in the future.
> -      '';
> -    };
> -
>    };
>  
> +  imports = [

duplicate. Also try to avoid reformat
