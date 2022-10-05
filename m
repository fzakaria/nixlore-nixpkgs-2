From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [DRAFT] monica: init at 3.7.0 & nixos-module
Date: Wed, 05 Oct 2022 12:44:24 +0000
Message-ID: <162775.rc987878505@nixpkgs.nixlore.dev>
In-Reply-To: <162775.patch.2e7ea1d7c296@nixpkgs.nixlore.dev>
References: <162775@nixpkgs.nixlore.dev> <162775.patch.2e7ea1d7c296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162775#discussion_r987878505
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
> @@ -0,0 +1,457 @@
> [...]
> +        The hostname to serve monica on.
> +      '';
> +    };
> +
> +    appURL = mkOption {
> +      description = ''
> +        The root URL that you want to host monica on. All URLs in monica will be generated using this value.
> +        If you change this in the future you may need to run a command to update stored URLs in the database. Command example: `php artisan monica:update-url https://old.example.com https://new.example.com`

```suggestion
        The root URL that you want to host monica on. All URLs in monica will be generated using this value.
        If you change this in the future you may need to run a command to update stored URLs in the database.
        Command example: <code>php artisan monica:update-url https://old.example.com https://new.example.com</code>
```
