From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: better mod support
Date: Tue, 29 Nov 2022 23:07:07 +0000
Message-ID: <198835.rc1035371651@nixpkgs.nixlore.dev>
In-Reply-To: <198835.patch.5faeb3ba2db1@nixpkgs.nixlore.dev>
References: <198835@nixpkgs.nixlore.dev> <198835.patch.5faeb3ba2db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198835#discussion_r1035371651
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -136,6 +136,13 @@ in
>            derivations via nixos-channel. Until then, this is for experts only.
>          '';
>        };
> +      mods-dat = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = lib.mdDoc ''
> +        Mods settings can be changed by specifying a dat file.

Indent slightly more, and if possible include a link to what this is. It's not obvious from reading this description.
