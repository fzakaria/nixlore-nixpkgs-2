From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csexp: 1.4.0 -> 1.5.1
Date: Sun, 06 Jun 2021 19:13:47 +0000
Message-ID: <125800.rc646175093@nixpkgs.nixlore.dev>
In-Reply-To: <125800.rc646174406@nixpkgs.nixlore.dev>
References: <125800@nixpkgs.nixlore.dev> <125800.rc646174406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125800#discussion_r646175093
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
> @@ -2,23 +2,24 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/ocaml-dune/csexp/releases/download/${version}/csexp-${version}.tbz";
> -    sha256 = "sha256-jj1vyofxAqEm3ui3KioNFG8QQ5xHIY38FJ1Rvz7fNk4=";
> +    sha256 = "sha256-1gXkBl+pCliABEDvLzOi2TE5i/LCIGGorLffhFwKrAI=";
>    };
>  
> -  propagatedBuildInputs = [ result ];
> +  minimumOCamlVersion = "4.02.3";

Done.
