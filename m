From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 02:21:43 +0000
Message-ID: <244907.rc1482337534@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271342431@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271342431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1482337534
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,66 @@
> [...]
> +      example = literalExpression ''{ systemd-boot = finalSystemBootBuilder; }'';
> +      internal = true;
> +      description = lib.mdDoc ''
> +        An attribute set of builder for any potential bootloader.
> +        This is set internally by each bootloader with their
> +        final system boot builder script.
> +      '';
> +    };

Let me know if you feel like this is still a concern in the current model.
