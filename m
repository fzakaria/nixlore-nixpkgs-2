From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201202w: init at 1.0.0
Date: Fri, 27 Jan 2023 01:59:37 +0000
Message-ID: <159393.rc1088523872@nixpkgs.nixlore.dev>
In-Reply-To: <159393.patch.259f921a9b98@nixpkgs.nixlore.dev>
References: <159393@nixpkgs.nixlore.dev> <159393.patch.259f921a9b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159393#discussion_r1088523872
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +        Epson XP-33 Series
> +      To use the driver adjust your configuration.nix file:
> +        services.printing = {
> +          enable = true;
> +          drivers = [ pkgs.epson-201202w ];
> +        };
> +    '';
> +    license = with licenses; [ lgpl21 epson ];

nit: sort:
```suggestion
    license = with licenses; [ epson lgpl21 ];
```
