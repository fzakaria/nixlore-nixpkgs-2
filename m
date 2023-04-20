From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gsl: Compatible with dune 3
Date: Thu, 20 Apr 2023 12:04:42 +0000
Message-ID: <227233.rc1172488317@nixpkgs.nixlore.dev>
In-Reply-To: <227233.patch.3d543a37c724@nixpkgs.nixlore.dev>
References: <227233@nixpkgs.nixlore.dev> <227233.patch.3d543a37c724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227233#discussion_r1172488317
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gsl/default.nix b/pkgs/development/ocaml-modules/gsl/default.nix
> @@ -1,18 +1,43 @@
> [...]
> +  minimalOCamlVersion = "4.12";
>  
> -  minimumOCamlVersion = "4.08";
> -
> -  src = fetchurl {
> -    url = "https://github.com/mmottl/gsl-ocaml/releases/download/${version}/gsl-${version}.tbz";
> -    sha256 = "1mpzcgbrha2l8iikqbmn32668v2mnnsykxg5n5jgs0qnskn2nvrn";
> +  src = fetchFromGitHub {

Just for info, the patches doesn't apply correctly when fetching the released source code instead.
