From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.loader.systemd-boot: add extraInstallCommands option
Date: Mon, 14 Nov 2022 13:02:55 +0000
Message-ID: <200715.rc1021506947@nixpkgs.nixlore.dev>
In-Reply-To: <200715.rc1021464890@nixpkgs.nixlore.dev>
References: <200715@nixpkgs.nixlore.dev> <200715.rc1021464890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200715#discussion_r1021506947
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -99,6 +105,16 @@ in {
>        '';
>      };
>  
> +    extraInstallCommands = mkOption {
> +      default = "";
> +      example = "";
> +      type = types.lines;
> +      description = lib.mdDoc ''

I've added an example I was currently playing with. Maybe there is a better way to do that, but I've found that this mechanism that the GRUB module already has can be very helpful when dealing with custom boot entries.
