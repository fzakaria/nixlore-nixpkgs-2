From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Wed, 27 Dec 2023 09:07:20 +0000
Message-ID: <241247.rc1436864453@nixpkgs.nixlore.dev>
In-Reply-To: <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1436864453
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -251,6 +251,20 @@ in
>            For instance, SSH sessions may time out more easily.
>          '';
>        };
> +
> +      webHome = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "pkgs.flood-for-transmission";

Great!
