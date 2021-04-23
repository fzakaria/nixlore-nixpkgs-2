From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sedlex_2: 2.2 -> 2.3
Date: Fri, 23 Apr 2021 13:11:53 +0000
Message-ID: <119622.rc619208222@nixpkgs.nixlore.dev>
In-Reply-To: <119622.rc615243283@nixpkgs.nixlore.dev>
References: <119622@nixpkgs.nixlore.dev> <119622.rc615243283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119622#discussion_r619208222
X-GitHub-Login: marsam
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

yes, it needs to be propagated for ppx_sedlex
