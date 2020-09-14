From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] minecraft-server: add declarative setting for ops.json
Date: Mon, 14 Sep 2020 23:29:09 +0000
Message-ID: <92711.rc488293345@nixpkgs.nixlore.dev>
In-Reply-To: <92711@nixpkgs.nixlore.dev>
References: <92711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92711#discussion_r488293345
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -117,9 +122,55 @@ in {
> [...]
> +                '';
> +              };
> +              level = mkOption {
> +                type = int;
> +                description = "Level of the OP permissions of the OP user.";
> +              };
> +            };
> +          });

`ops.json` also features a `"bypassesPlayerLimit": bool` option that I suggest adding here (defaulting to `false`).
