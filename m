From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sat, 10 May 2025 19:48:26 +0000
Message-ID: <245155.rc2083277441@nixpkgs.nixlore.dev>
In-Reply-To: <245155.rc2030135346@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.rc2030135346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r2083277441
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
> @@ -93,7 +92,8 @@ runTest (
>              {
>                "redis": {
>                  "password": "secret"
> -              }
> +              },
> +              "dbpass": "${databasePassword}"

> Heh, me too. Would you be up for adding this as well to the LoadCredential code @networkException ? :)

Added in https://github.com/NixOS/nixpkgs/pull/405970
