From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 20:48:41 +0000
Message-ID: <244907.rc1271341239@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271341194@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271341194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271341239
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,66 @@
> [...]
> +      '';
> +    };
> +    boot.loader.enabled = mkOption {
> +      type = types.enum [
> +        "systemd-boot"
> +        "grub"
> +        "generic-extlinux-compatible"
> +      ];

I think it would be helpful to have @roberth from the getgo (and FWIW, if it was not clear, this PR has no intention to break things and backward compatibility yet, I am not even expecting to land it in 23.11 FWIW.)
