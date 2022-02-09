From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Wed, 09 Feb 2022 10:58:35 +0000
Message-ID: <158586.rc802537963@nixpkgs.nixlore.dev>
In-Reply-To: <158586.rc801515796@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.rc801515796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r802537963
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,396 @@
> [...]
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.nullOr types.lines;
> +      default = null;
> +      example = ''
> +        ALLOWED_IFRAME_HOSTS="https://example.com"
> +        WKHTMLTOPDF=/home/user/bins/wkhtmltopdf

So: `WKHTMLTOPDF=${pkgs.wkhtmltopdf}/bin/wkhtmltopdf`
