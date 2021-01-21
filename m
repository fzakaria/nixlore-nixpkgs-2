From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzstream: init at 1.5
Date: Thu, 21 Jan 2021 16:08:08 +0000
Message-ID: <110330.rc562003395@nixpkgs.nixlore.dev>
In-Reply-To: <110330.patch.8d6960141862@nixpkgs.nixlore.dev>
References: <110330@nixpkgs.nixlore.dev> <110330.patch.8d6960141862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110330#discussion_r562003395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gzstream/default.nix b/pkgs/development/libraries/gzstream/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, fetchurl, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gzstream";
> +  version = "1.5";
> +
> +  src = fetchurl {
> +    url = "https://www.cs.unc.edu/Research/compgeom/gzstream/gzstream.tgz";

Please upload the file to web.archive.org.
