From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Sun, 02 Apr 2023 14:22:46 +0000
Message-ID: <223745.rc1155321011@nixpkgs.nixlore.dev>
In-Reply-To: <223745.rc1155316575@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev> <223745.rc1155316575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1155321011
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
> @@ -66,7 +66,7 @@ buildDunePackage rec {
>    pname = "ppxlib";
>    inherit version;
>  
> -  duneVersion = if param.useDune2 or true then "2" else "1";
> +  duneVersion = if param.useDune2 or true then "3" else "1";

Ah ok. That is hard to read, but I guess only temporary. I think I asked this before, but isn't `useDune2 = true` -> 3 a bit strange?
