From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Sun, 09 Jul 2023 06:38:09 +0000
Message-ID: <237908.rc1257423039@nixpkgs.nixlore.dev>
In-Reply-To: <237908.rc1257366741@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.rc1257366741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1257423039
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -98,7 +98,8 @@ in
> [...]
>          # Dimensions are 48x48 to match GDM logo
>          default = "${nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake-white.png";
> -        defaultText = literalExpression ''pkgs.fetchurl {
> +        defaultText = literalExpression ''"''${nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake-white.png"'';
> +        example = literalExpression ''pkgs.fetchurl {
>            url = "https://nixos.org/logo/nixos-hires.png";
>            sha256 = "1ivzgd7iz0i06y36p8m5w48fd8pjqwxhdaavc0pxs7w1g7mcy5si";
>          }'';

Fixed in https://github.com/NixOS/nixpkgs/pull/242420
