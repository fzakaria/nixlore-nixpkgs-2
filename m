From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Tue, 08 Feb 2022 11:22:29 +0000
Message-ID: <158586.rc801526944@nixpkgs.nixlore.dev>
In-Reply-To: <158586.rc801516560@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.rc801516560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r801526944
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,396 @@
> [...]
> +        }
> +      ];
> +    };
> +
> +    services.phpfpm.pools.snipe-it = {
> +      inherit user;
> +      inherit group;
> +      phpPackage = pkgs.php74;

php requirements are PHP >= 7.4 < 8.0
