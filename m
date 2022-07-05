From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Tue, 05 Jul 2022 22:11:54 +0000
Message-ID: <118093.rc914246325@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc912858765@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc912858765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r914246325
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -16,6 +16,14 @@ foldl
>        inherit system pkgs;
>        nextcloudVersion = ver;
>      };
> +    "with-declarative-redis${toString ver}" = import ./with-declarative-redis.nix {
> +      inherit system pkgs;
> +      nextcloudVersion = ver;
> +    };
> +    "with-secrets${toString ver}" = import ./with-secrets.nix {

done that too
