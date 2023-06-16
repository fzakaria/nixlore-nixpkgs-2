From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 16 Jun 2023 15:59:14 +0000
Message-ID: <231951.rc1232433483@nixpkgs.nixlore.dev>
In-Reply-To: <231951.r1483800805@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.r1483800805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1232433483
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -238,10 +262,46 @@ in {
>        '';
>      };
>  
> +    secureBoot = mkOption {

`boot.loader.systemd-boot.secureBoot` gives me an intuition that it is part of functionalities of systemd-boot itself. But lanzaboote is a separated project to bridge it to NixOS.
Is it better to change the option path to reflect that, maybe like `boot.loader.systemd-boot.lanzaboote`? I think it's still discoverable by searching "secure boot" in the manual.
