From: "palas" <palas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201202w: init at 1.0.0
Date: Thu, 26 Jan 2023 20:28:52 +0000
Message-ID: <159393.rc1088309222@nixpkgs.nixlore.dev>
In-Reply-To: <159393.rc1038750506@nixpkgs.nixlore.dev>
References: <159393@nixpkgs.nixlore.dev> <159393.rc1038750506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159393#discussion_r1088309222
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +        To use the driver adjust your configuration.nix file:
> +          services.printing = {
> +            enable = true;
> +            drivers = [ pkgs.epson-201202w ];
> +          };
> +      '';
> +      license = with licenses; [ lgpl21 epson ];
> +      platforms = platforms.linux;

I haven't tried, I don't have access to `darwin` machines
