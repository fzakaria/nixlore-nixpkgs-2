From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Fri, 04 Mar 2022 11:00:33 +0000
Message-ID: <162745.rc819473569@nixpkgs.nixlore.dev>
In-Reply-To: <162745.patch.72c617130523@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.patch.72c617130523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r819473569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elina/default.nix b/pkgs/development/ocaml-modules/elina/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ apron camlidl gmp mpfr ];
>  
> -  strictDeps = true;
> +  strictDeps = false;

Why?
