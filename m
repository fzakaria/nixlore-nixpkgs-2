From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraConfig
Date: Mon, 23 Nov 2020 08:37:31 +0000
Message-ID: <103323.rc528538076@nixpkgs.nixlore.dev>
In-Reply-To: <103323.rc520732740@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev> <103323.rc520732740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323#discussion_r528538076
X-GitHub-Login: SuperSandro2000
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

I am using Nextcloud for a while now and newer saw this use case.
