From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Wed, 08 Dec 2021 20:23:25 +0000
Message-ID: <148785.rc765218717@nixpkgs.nixlore.dev>
In-Reply-To: <148785.rc765214205@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.rc765214205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r765218717
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -493,6 +498,7 @@ in {
>            revokedDir = mkOption {
>              type = types.path;
>              default = "${config.baseDirectory}/revoked";
> +            defaultText = literalExpression ''"''${baseDirectory}/revoked"'';

> Do you think you could use a patch like this to simplify many of these changes?

we had actually thought about doing *exactly that*, but then decided against it out of fear that it'll just make it impossible to get this merged. if you think it's wortwhile doing though, all for it!
