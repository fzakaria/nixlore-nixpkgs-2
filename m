From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.postgres: move the generated statement at the top of the file
Date: Mon, 11 Sep 2023 11:57:03 +0000
Message-ID: <249792.rc1321434245@nixpkgs.nixlore.dev>
In-Reply-To: <249792.patch.b53c715e504f@nixpkgs.nixlore.dev>
References: <249792@nixpkgs.nixlore.dev> <249792.patch.b53c715e504f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249792#discussion_r1321434245
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -106,6 +106,7 @@ in
>        identMap = mkOption {
>          type = types.lines;
>          default = "";
> +        example = "restya-board-users restya-board restya_board";

Not sure if that'll help much, especially the last two elements. Also, the general form is described right below in the description.
