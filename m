From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Mon, 19 Jul 2021 14:34:46 +0000
Message-ID: <118093.rc672355363@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc604807986@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc604807986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r672355363
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -367,6 +367,32 @@ in {
> [...]
> +
> +    extraOptions = mkOption {
> +      type = with types; attrsOf anything;
> +      default = {};
> +      description = ''
> +        Extra options which should be appended to nextcloud's config.php file.
> +      '';
> +      example = {

It's correct though becaues it gives you better formatting.
