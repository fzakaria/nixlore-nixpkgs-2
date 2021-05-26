From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zthrottle: init
Date: Wed, 26 May 2021 18:20:46 +0000
Message-ID: <124523.rc640017045@nixpkgs.nixlore.dev>
In-Reply-To: <124523.rc640009480@nixpkgs.nixlore.dev>
References: <124523@nixpkgs.nixlore.dev> <124523.rc640009480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124523#discussion_r640017045
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zthrottle/default.nix b/pkgs/tools/misc/zthrottle/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub, zsh }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zthrottle";
> +  version = "git-2017-7-24";

Thanks for the quick review. :D
