From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.postgres: move the generated statement at the top of the file
Date: Mon, 18 Sep 2023 20:44:37 +0000
Message-ID: <249792.rc1329259518@nixpkgs.nixlore.dev>
In-Reply-To: <249792.rc1321434245@nixpkgs.nixlore.dev>
References: <249792@nixpkgs.nixlore.dev> <249792.rc1321434245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249792#discussion_r1329259518
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -106,6 +106,7 @@ in
>        identMap = mkOption {
>          type = types.lines;
>          default = "";
> +        example = "restya-board-users restya-board restya_board";

done. Let me know if that's better
