From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Wed, 08 Dec 2021 20:28:47 +0000
Message-ID: <148785.rc765222042@nixpkgs.nixlore.dev>
In-Reply-To: <148785.rc765214205@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.rc765214205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r765222042
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -493,6 +498,7 @@ in {
>            revokedDir = mkOption {
>              type = types.path;
>              default = "${config.baseDirectory}/revoked";
> +            defaultText = literalExpression ''"''${baseDirectory}/revoked"'';

I think it's very worthwhile indeed! For this PR it's kind of optional but still nice, however for https://github.com/NixOS/nixpkgs/pull/97023 it will be essential to have.
