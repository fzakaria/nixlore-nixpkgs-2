From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Tue, 17 Aug 2021 10:46:50 +0000
Message-ID: <118093.rc690252326@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc604807986@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc604807986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r690252326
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

Please use `literalExample '' /* nix value */ ''` here.
