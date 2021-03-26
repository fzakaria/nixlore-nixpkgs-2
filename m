From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Fri, 26 Mar 2021 11:02:42 +0000
Message-ID: <117096.rc602192163@nixpkgs.nixlore.dev>
In-Reply-To: <117096.rc602171650@nixpkgs.nixlore.dev>
References: <117096@nixpkgs.nixlore.dev> <117096.rc602171650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117096#discussion_r602192163
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchzip }:
> +let
> +  pname = "vollkorn";
> +  version = "4.105";
> +in
> +fetchzip {
> +  name = "${pname}-${version}";
> +  url = "http://vollkorn-typeface.com/download/vollkorn-4-105.zip";

#117679
