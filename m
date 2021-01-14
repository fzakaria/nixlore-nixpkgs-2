From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune_2: 2.7.1 -> 2.8.1, ocamlPackages.mdx: 1.7.0 -> 1.8.0
Date: Thu, 14 Jan 2021 07:04:50 +0000
Message-ID: <109325.rc557082046@nixpkgs.nixlore.dev>
In-Reply-To: <109325.patch.8aee2897bd58@nixpkgs.nixlore.dev>
References: <109325@nixpkgs.nixlore.dev> <109325.patch.8aee2897bd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109325#discussion_r557082046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune/2.nix b/pkgs/development/tools/ocaml/dune/2.nix
> @@ -6,25 +6,17 @@ else
> [...]
>  
>    buildInputs = [ ocaml findlib ];
>  
>    buildFlags = "release";
>  
> -  patches = [
> -    # Fix setup.ml configure path. Remove with the next release.
> -    (fetchpatch {

Please remove fetchpatch from inputs.
