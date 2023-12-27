From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Wed, 27 Dec 2023 08:39:30 +0000
Message-ID: <241247.rc1436847053@nixpkgs.nixlore.dev>
In-Reply-To: <241247.rc1436810877@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.rc1436810877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1436847053
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -251,6 +251,16 @@ in
> [...]
>        };
> +
> +      webHome = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "pkgs.flood-for-transmission";
> +        description = lib.mdDoc ''
> +          Used as the value of `TRANSMISSION_WEB_HOME` if not `null`.

Thanks! I followed your suggestion for the most part. Regarding the usage of this option, the first example is enough.
