From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 10:23:27 +0000
Message-ID: <183717.rc933963124@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933448530@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933448530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933963124
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,485 @@
> [...]
> +
> +                8 (or "sha512")
> +
> +                9 (or "sha256")
> +              '';
> +            };
> +            cryptDefault = mkOption {
> +              type = types.nullOr (types.enum [ "md5" "sha256" "sha512" "blowfish" ]);

Seems reasonable.
