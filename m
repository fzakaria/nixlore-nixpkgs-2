From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: modernize
Date: Mon, 26 Jul 2021 09:47:43 +0000
Message-ID: <131529.rc676453921@nixpkgs.nixlore.dev>
In-Reply-To: <131529.patch.22239a1c266c@nixpkgs.nixlore.dev>
References: <131529@nixpkgs.nixlore.dev> <131529.patch.22239a1c266c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131529#discussion_r676453921
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/jdbc/default.nix b/pkgs/servers/sql/mysql/jdbc/default.nix
> @@ -1,18 +1,32 @@
> -{lib, stdenv, fetchurl, ant, unzip}:
> +{ lib, stdenv, fetchurl, ant, unzip }:
>  
>  stdenv.mkDerivation rec {
> -  name = "mysql-connector-java-5.1.46";
> -  builder = ./builder.sh;
> +  pname = "mysql-connector-java";
> +  version = "5.1.46";

Latest of 5.x series is `5.1.49`
