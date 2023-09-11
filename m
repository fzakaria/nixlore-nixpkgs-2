From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.postgres: move the generated statement at the top of the file
Date: Mon, 11 Sep 2023 12:21:36 +0000
Message-ID: <249792.rc1321466406@nixpkgs.nixlore.dev>
In-Reply-To: <249792.rc1321434245@nixpkgs.nixlore.dev>
References: <249792@nixpkgs.nixlore.dev> <249792.rc1321434245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249792#discussion_r1321466406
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

The description is open to interpretation while the example is somethink you know you can copy/paste. I think it's useful/complementary.
