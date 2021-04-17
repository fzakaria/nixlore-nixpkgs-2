From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sedlex_2: 2.2 -> 2.3
Date: Sat, 17 Apr 2021 11:22:49 +0000
Message-ID: <119622.rc615243283@nixpkgs.nixlore.dev>
In-Reply-To: <119622.patch.d61b96cadb3c@nixpkgs.nixlore.dev>
References: <119622@nixpkgs.nixlore.dev> <119622.patch.d61b96cadb3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119622#discussion_r615243283
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sedlex/2.nix b/pkgs/development/ocaml-modules/sedlex/2.nix
> @@ -32,19 +31,19 @@ let
> [...]
>      rev = "v${version}";
> -    sha256 = "18dwl2is5j26z6b1c47b81wvcpxw44fasppdadsrs9vsw63rwcm3";
> +    sha256 = "0iw3phlaqr27jdf857hmj5v5hdl0vngbb2h37p2ll18sw991fxar";
>    };
>  
>    propagatedBuildInputs = [
> -    gen uchar ocaml-migrate-parsetree ppx_tools_versioned
> +    gen uchar ppxlib

Are you sure that `ppxlib` should be propagated?
