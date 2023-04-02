From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Sun, 02 Apr 2023 13:55:46 +0000
Message-ID: <223745.rc1155316737@nixpkgs.nixlore.dev>
In-Reply-To: <223745@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1155316737
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -28,9 +28,7 @@ buildDunePackage {
>  
>    minimumOCamlVersion = "4.08";
>  
> -  useDune2 = true;
> -
> -  strictDeps = true;

What does strictDeps do exactly? I notice that we remove it a lot here.
