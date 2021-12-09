From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirrel-sql: Add jtds as a driver.
Date: Thu, 09 Dec 2021 07:50:39 +0000
Message-ID: <147191.rc765504200@nixpkgs.nixlore.dev>
In-Reply-To: <147191.rc759560632@nixpkgs.nixlore.dev>
References: <147191@nixpkgs.nixlore.dev> <147191.rc759560632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147191#discussion_r765504200
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mssql/jdbc/jtds.nix b/pkgs/servers/sql/mssql/jdbc/jtds.nix
> @@ -0,0 +1,27 @@
> +{lib, stdenv, fetchurl, unzip}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "jtds";
> +  version = "1.3.1";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/jtds/files/jtds/${version}/${pname}-${version}-dist.zip";

Thanks for the review, I've changed my pull request to use a mirror URL.
