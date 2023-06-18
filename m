From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 18 Jun 2023 15:45:16 +0000
Message-ID: <231951.rc1233328409@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1232433483@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1232433483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1233328409
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -238,10 +262,46 @@ in {
>        '';
>      };
>  
> +    secureBoot = mkOption {

I am planning to move it *after* to this level, only when we will figure out composition of bootloaders or lanzaboote will have multiple backends.
