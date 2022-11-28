From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.snowflake-connector-python: 2.8.0 -> 2.8.2
Date: Mon, 28 Nov 2022 12:55:25 +0000
Message-ID: <203398.rc1033508515@nixpkgs.nixlore.dev>
In-Reply-To: <203398.patch.c3a00241700d@nixpkgs.nixlore.dev>
References: <203398@nixpkgs.nixlore.dev> <203398.patch.c3a00241700d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203398#discussion_r1033508515
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "snowflake-sqlalchemy";
> -  version = "1.4.3";
> +  version = "1.4.4";

Is this upgrade needed for the upgrade of `snowflake-connector-python`? The release notes of the two libs did not make that obvious.
