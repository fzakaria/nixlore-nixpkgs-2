From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sun, 10 Oct 2021 09:51:13 +0000
Message-ID: <119638.rc725611329@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc720346889@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc720346889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r725611329
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -79,6 +80,59 @@ in {
> [...]
> +      description = ''
> +        Data storage path of nextcloud.  Will be <xref linkend="opt-services.nextcloud.home" /> by default.
> +        This folder will be populated with a config.php and data folder which contains the state of the instance (excl the database).";
> +      '';
> +      example = "/mnt/nextcloud-file";
> +    };
> +    extraApps = mkOption {
> +      type = types.attrsOf types.package;

But even if i would like to see something else, the current PR is definitely a improvement! So, i approved it as it is. 
Thanks both of you!
