From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alda: init at 1.4.2
Date: Sun, 21 Jun 2020 10:44:33 +0000
Message-ID: <91176.rc443206505@nixpkgs.nixlore.dev>
In-Reply-To: <91176.patch.3d093cbbea2d@nixpkgs.nixlore.dev>
References: <91176@nixpkgs.nixlore.dev> <91176.patch.3d093cbbea2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91176#discussion_r443206505
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/alda/default.nix b/pkgs/development/interpreters/alda/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, jre }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "alda";
> +  version = "1.4.2";
> +
> +  src = fetchurl {

Please use `fetchFromGitHub` here.
