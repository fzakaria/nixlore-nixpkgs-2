From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Wed, 08 Dec 2021 20:31:53 +0000
Message-ID: <148785.rc765223931@nixpkgs.nixlore.dev>
In-Reply-To: <148785.rc765214205@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.rc765214205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r765223931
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

agreed! we can totally spin another PR that updates all the changes we've made so far. could run parallel to #149532, rebasing for those changes is easy enough.
