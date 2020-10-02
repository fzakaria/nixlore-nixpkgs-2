From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Fri, 02 Oct 2020 13:54:25 +0000
Message-ID: <99319.rc498836434@nixpkgs.nixlore.dev>
In-Reply-To: <99319.rc498829335@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.rc498829335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498836434
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "msglint";
> +  version = "1.04";
> +
> +  sourceRoot = ".";

The tarball does not contain a directory, but extracts the files in the current working directory. Thus, one manually has to adjust the `sourceRoot`.
