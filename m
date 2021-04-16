From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 16 Apr 2021 15:58:17 +0000
Message-ID: <119638.rc614953468@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r614953468
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -76,6 +77,16 @@ in {
> [...]
> +      type = types.str;
> +      default = null;
> +      description = "Data storage path of nextcloud.";
> +    };
> +    extraApps = mkOption {
> +      type = types.attrsOf types.package;
> +      default = { };
> +      description = "Extra apps to install";

An example would probably be useful here.
