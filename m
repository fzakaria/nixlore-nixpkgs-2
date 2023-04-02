From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monica: init at 4.0.0 & nixos-module
Date: Sun, 02 Apr 2023 00:39:58 +0000
Message-ID: <224212.rc1155218017@nixpkgs.nixlore.dev>
In-Reply-To: <224212.patch.33a7f368b40c@nixpkgs.nixlore.dev>
References: <224212@nixpkgs.nixlore.dev> <224212.patch.33a7f368b40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224212#discussion_r1155218017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
> @@ -0,0 +1,470 @@
> [...]
> +        The hostname to serve monica on.
> +      '';
> +    };
> +
> +    appURL = mkOption {
> +      description = lib.mdDoc ''
> +        The root URL that you want to host monica on. All URLs in monica will be generated using this value.
> +        If you change this in the future you may need to run a command to update stored URLs in the database. Command example: `php artisan monica:update-url https://old.example.com https://new.example.com`

```suggestion
        If you change this in the future you may need to run a command to update stored URLs in the database.
        Command example: <code>php artisan monica:update-url https://old.example.com https://new.example.com</code>
```
