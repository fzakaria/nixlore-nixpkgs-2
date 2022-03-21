From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 23:08:17 +0000
Message-ID: <165151.rc831613260@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831586443@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831586443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831613260
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -92,26 +114,49 @@ in
> [...]
> +            flashDevice = cfg.settings."${mcu}".serial;
> +            firmwareConfig = cfg.firmware."${mcu}".firmwareConfig;
> +          })
> +          firmwares;
> +      in
> +      [ klipper-genconf ] ++ firmwareFlasher ++ attrValues firmwares;
>    };
>  }

Sorry 🙏 
Just hit the format button 😓
