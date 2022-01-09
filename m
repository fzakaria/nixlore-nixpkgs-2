From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 02:30:43 +0000
Message-ID: <153038.rc780727147@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780727147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -50,15 +61,24 @@ in {
> [...]
>      };
> +
> +    plugins = mkOption {
> +      default = [ ];
> +      type = types.listOf types.package;
> +      example = literalExpression "[ pkgs.nodePackages.thelounge-theme-solarized ]";
> +      description = ''
> +        The Lounge plugins to install.

It would be awesome if you would give a hint, how to discover these plugins in nixpkgs.
