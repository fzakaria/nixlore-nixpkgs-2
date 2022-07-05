From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Tue, 05 Jul 2022 22:11:10 +0000
Message-ID: <118093.rc914245940@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc912855816@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc912855816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r914245940
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -547,6 +549,33 @@ in {
> [...]
>  
> +    extraOptions = mkOption {
> +      type = jsonFormat.type;
> +      default = {};
> +      description = ''
> +        Extra options which should be appended to nextcloud's config.php file.
> +      '';
> +      example = literalExample '' {

changed it
