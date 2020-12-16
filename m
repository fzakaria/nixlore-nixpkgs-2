From: "HectorAE" <HectorAE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Wed, 16 Dec 2020 21:36:44 +0000
Message-ID: <105843.rc544640339@nixpkgs.nixlore.dev>
In-Reply-To: <105843.rc535843458@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.rc535843458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r544640339
X-GitHub-Login: HectorAE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub, autoconf, automake, libtool }:
> +
> +let
> +  name = "quickfix";
> +  version = "1.15.1";
> +in stdenv.mkDerivation rec {
> +  inherit name;

Fixed.
