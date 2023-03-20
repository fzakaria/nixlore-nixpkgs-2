From: "dweipert-3138720606" <dweipert-3138720606@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpDocumentor: init at 3.3.1
Date: Mon, 20 Mar 2023 13:06:55 +0000
Message-ID: <221985.rc1142085754@nixpkgs.nixlore.dev>
In-Reply-To: <221985.rc1141315873@nixpkgs.nixlore.dev>
References: <221985@nixpkgs.nixlore.dev> <221985.rc1141315873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221985#discussion_r1142085754
X-GitHub-Login: dweipert-3138720606
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phpDocumentor/default.nix b/pkgs/tools/misc/phpDocumentor/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, makeWrapper, lib, php }:
> +let
> +  pname = "phpDocumentor";

Did you mean to reference another package here? Because there's no `rec` keyword there.
