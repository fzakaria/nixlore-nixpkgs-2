From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: improve documentation
Date: Sat, 05 Aug 2023 21:40:50 +0000
Message-ID: <247384.rc1285126546@nixpkgs.nixlore.dev>
In-Reply-To: <247384.patch.c7a9f7c13206@nixpkgs.nixlore.dev>
References: <247384@nixpkgs.nixlore.dev> <247384.patch.c7a9f7c13206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247384#discussion_r1285126546
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -424,15 +433,16 @@ in {
>          example = "DE";
>          description = lib.mdDoc ''
>            ::: {.warning}
> -          This option exists since Nextcloud 21! If older versions are used,
> -          this will throw an eval-error!
> +          This option was introduced in Nextcloud 21! If older versions
> +          are used, this will throw an evaluation error!
>            :::

Considering that the minimum version we support nowadays is v25, we can drop this warning entirely.
