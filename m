From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirrel-sql: Add jtds as a driver.
Date: Tue, 30 Nov 2021 18:39:24 +0000
Message-ID: <147191.rc759560632@nixpkgs.nixlore.dev>
In-Reply-To: <147191.patch.b0404e6696d0@nixpkgs.nixlore.dev>
References: <147191@nixpkgs.nixlore.dev> <147191.patch.b0404e6696d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147191#discussion_r759560632
X-GitHub-Login: SuperSandro2000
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

Please use a mirror:// style URL.
