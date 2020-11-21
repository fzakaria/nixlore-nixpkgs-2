From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraConfig
Date: Sat, 21 Nov 2020 19:59:46 +0000
Message-ID: <103323.rc528236512@nixpkgs.nixlore.dev>
In-Reply-To: <103323.rc520732740@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev> <103323.rc520732740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323#discussion_r528236512
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -263,6 +263,14 @@ in {
> [...]
> +
> +      extraConfig = mkOption {
> +        type = types.nullOr types.lines;
> +        default = null;
> +        description = ''
> +          Extra text to append to nextcloud override config options.
> +        '';
> +      };

what if you need to code a function inside config.php? it's an executable file for a reason probably, even though I'm not a Nextcloud pro
