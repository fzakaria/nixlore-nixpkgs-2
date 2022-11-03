From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Thu, 03 Nov 2022 09:46:00 +0000
Message-ID: <199040.rc1012682796@nixpkgs.nixlore.dev>
In-Reply-To: <199040.rc1010929841@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.rc1010929841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1012682796
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -425,6 +425,14 @@ in {
>            Do automatic database migrations.
>          '';
>        };
> +
> +      mediaAutoRemove = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

That makes sense, I suppose.
