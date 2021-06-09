From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.parmap: 1.2 -> 1.2.3
Date: Wed, 09 Jun 2021 21:48:17 +0000
Message-ID: <125876.rc648707943@nixpkgs.nixlore.dev>
In-Reply-To: <125876.rc648695072@nixpkgs.nixlore.dev>
References: <125876@nixpkgs.nixlore.dev> <125876.rc648695072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125876#discussion_r648707943
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/parmap/default.nix b/pkgs/development/ocaml-modules/parmap/default.nix
> @@ -2,23 +2,25 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/rdicosmo/${pname}/releases/download/${version}/${pname}-${version}.tbz";
> -    sha256 = "sha256-XUXptzD0eytaypaBQ+EBp4iVFRE6/Y0inS93t/YZrM8=";
> +    sha256 = "sha256-W7T0vcbOsNirvrjY4GgFIZDTZds/g/hAZHIUcqkO6PE=";
>    };
>  
> +  minimalOCamlVersion = "4.03";

Done.
