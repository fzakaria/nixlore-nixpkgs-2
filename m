From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Mon, 14 Feb 2022 18:48:08 +0000
Message-ID: <158586.rc806141281@nixpkgs.nixlore.dev>
In-Reply-To: <158586.rc802540680@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.rc802540680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r806141281
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,394 @@
> [...]
> +        ${pkgs.php}/bin/php artisan config:clear
> +        ${pkgs.php}/bin/php artisan view:clear
> +        ${pkgs.php}/bin/php artisan config:cache
> +        ${pkgs.php}/bin/php artisan passport:install
> +        #${pkgs.php}/bin/php artisan route:cache
> +        #${pkgs.php}/bin/php artisan view:cache
> +      '';
> +    };

I have changed the config file generation to match the example from the bookstack NixOS module.
