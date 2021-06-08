From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocplib-endian: 1.0 -> 1.1
Date: Tue, 08 Jun 2021 21:34:19 +0000
Message-ID: <125815.rc647809163@nixpkgs.nixlore.dev>
In-Reply-To: <125815.rc647770734@nixpkgs.nixlore.dev>
References: <125815@nixpkgs.nixlore.dev> <125815.rc647770734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125815#discussion_r647809163
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocplib-endian/default.nix b/pkgs/development/ocaml-modules/ocplib-endian/default.nix
> @@ -1,24 +1,23 @@
> [...]
>    src = fetchzip {
>      url = "https://github.com/OCamlPro/ocplib-endian/archive/${version}.tar.gz";
> -    sha256 = "0s1ld3kavz892b8awyxyg1mr98h2g61gy9ci5v6yb49bsii6wicw";
> +    sha256 = "sha256-zKsSkhlZBXSqPtw+/WN3pwo9plM9rDZfMbGVfosqb10=";
>    };
>  
> -  buildInputs = [ ocaml findlib ocamlbuild cppo ];
> +  minimalOCamlVersion = "4.02.3";

Done
