From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sat, 25 Sep 2021 19:41:30 +0000
Message-ID: <119638.rc716089749@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc624728957@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc624728957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r716089749
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -76,6 +77,17 @@ in {
> [...]
> +      default = null;
> +      description = "Data storage path of nextcloud. Will be services.nextcloud.home by default. This folder will be populated with a config and data folder which contain the state of the instance (excl the database).";
> +      example = "/mnt/nextcloud-files";
> +    };
> +    extraApps = mkOption {
> +      type = types.attrsOf types.package;
> +      default = { };
> +      description = "Extra apps to install. Should point to packages that have appinfo/info.xml in their root.";

done
