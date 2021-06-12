From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.magic-mime: 1.0.0 -> 1.1.3
Date: Sat, 12 Jun 2021 15:55:43 +0000
Message-ID: <125858.rc650406866@nixpkgs.nixlore.dev>
In-Reply-To: <125858.rc650403633@nixpkgs.nixlore.dev>
References: <125858@nixpkgs.nixlore.dev> <125858.rc650403633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125858#discussion_r650406866
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/magic-mime/default.nix b/pkgs/development/ocaml-modules/magic-mime/default.nix
> @@ -1,27 +1,23 @@
> [...]
> -stdenv.mkDerivation {
> -  pname = "ocaml-magic-mime";
> -  inherit version;
> -
> -  src = fetchzip {
> -    url = "https://github.com/mirage/ocaml-magic-mime/archive/v${version}.tar.gz";
> -    sha256 = "058d83hmxd5mjccxdm3ydchmhk2lca5jdg82jg0klsigmf4ida6v";
> +  src = fetchFromGitHub {

Done. I am correcting this in every PR but you were faster than my queue. :-)
