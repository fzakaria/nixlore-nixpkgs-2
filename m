From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Sun, 26 Mar 2023 18:44:56 +0000
Message-ID: <222524.rc1148616376@nixpkgs.nixlore.dev>
In-Reply-To: <222524@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1148616376
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage.nix b/pkgs/development/ocaml-modules/janestreet/janePackage.nix
> @@ -1,11 +1,11 @@
> [...]
> -{ pname, version ? defaultVersion, hash, buildInputs ? [], ...}@args:
> +{ pname, version ? defaultVersion, hash, buildInputs ? [ ], ... }@args:
>  
>  buildDunePackage (args // {
>    inherit version buildInputs;
>  
> -  useDune2 = false;
> +  duneVersion = "1";

Can you try 3?
