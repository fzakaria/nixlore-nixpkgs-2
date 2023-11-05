From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Sun, 05 Nov 2023 15:39:02 +0000
Message-ID: <255675.rc1382598024@nixpkgs.nixlore.dev>
In-Reply-To: <255675.rc1365653487@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.rc1365653487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1382598024
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,96 @@
> [...]
> +      ];
> +
> +      systemPackages = [
> +        pkgs.dolphin-stylized
> +        libsForQt5.konsole # for terminal panel
> +      ] ++ cfg.extraPackages
> +      ++ cfg.stylePackages;
> +    };

Changed as requested. It didn't occurred to me that I could just override the `dolphin` package, but that makes a lot of sense.
