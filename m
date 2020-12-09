From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Wed, 09 Dec 2020 17:46:10 +0000
Message-ID: <106008.rc539516494@nixpkgs.nixlore.dev>
In-Reply-To: <106008.rc537966794@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.rc537966794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r539516494
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -0,0 +1,59 @@
> [...]
> +        StateDirectory = "navidrome";
> +        RuntimeDirectory = "navidrome";
> +        RootDirectory = "/run/navidrome";
> +        ReadWritePaths = "";
> +        BindReadOnlyPaths = [
> +          builtins.storeDir
> +        ] ++ lib.optional (cfg.settings ? MusicFolder) cfg.settings.MusicFolder;
> +        CapabilityBoundingSet = "";

I can't find it and my pull request has not been merge
