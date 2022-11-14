From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.loader.systemd-boot: add extraInstallCommands option
Date: Mon, 14 Nov 2022 12:27:17 +0000
Message-ID: <200715.rc1021464890@nixpkgs.nixlore.dev>
In-Reply-To: <200715.patch.99a1b82d6123@nixpkgs.nixlore.dev>
References: <200715@nixpkgs.nixlore.dev> <200715.patch.99a1b82d6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200715#discussion_r1021464890
X-GitHub-Login: lassulus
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

maybe an example would be nice? just to know for what this could be used
