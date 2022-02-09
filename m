From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Wed, 09 Feb 2022 10:57:17 +0000
Message-ID: <158586.rc802536359@nixpkgs.nixlore.dev>
In-Reply-To: <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r802536359
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,394 @@
> [...]
> +      example = "/run/keys/snipe-it/appkey";
> +      type = types.path;
> +    };
> +
> +    hostName = mkOption {
> +      description = ''
> +        FQDN of the snipe-it instance.
> +        If you change this in the future you may need to run a command to update stored URLs in the database. Command example: `php artisan snipe-it:update-url https://old.example.com https://new.example.com`

The code here should reflect the command you have to run in NixOS, which would be `snipe-it snipe-it:update-url https://old.example.com https://new.example.com`
