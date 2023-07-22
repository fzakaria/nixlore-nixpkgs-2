From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 20:45:11 +0000
Message-ID: <244907.rc1271340920@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.67f46c173ecd@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.67f46c173ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271340920
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -82,6 +82,14 @@ in {
> [...]
>      };
>  
> +    finalBuilder = mkOption {
> +      internal = true;
> +      type = types.package;
> +      description = lib.mdDoc ''
> +        The final builder script to install this bootloader.
> +        '';

```suggestion
      '';
```
