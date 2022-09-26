From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 26 Sep 2022 18:53:56 +0000
Message-ID: <188389.rc980392506@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.8b22ca72cff3@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.8b22ca72cff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r980392506
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/lwt.nix b/pkgs/development/ocaml-modules/cstruct/lwt.nix
> @@ -4,11 +4,11 @@ if lib.versionOlder (cstruct.version or "1") "3"
> [...]
>  else
>  
> -buildDunePackage {
> -  pname = "cstruct-lwt";
> -  inherit (cstruct) version src useDune2 meta;
> +  buildDunePackage {
> +    pname = "cstruct-lwt";
> +    inherit (cstruct) version src meta;

`minimalOCamlVersion` could be inherited too.
