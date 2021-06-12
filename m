From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.index: 1.3.0 -> 1.3.1
Date: Sat, 12 Jun 2021 07:21:01 +0000
Message-ID: <125853.rc650359030@nixpkgs.nixlore.dev>
In-Reply-To: <125853.patch.85e6017c4c27@nixpkgs.nixlore.dev>
References: <125853@nixpkgs.nixlore.dev> <125853.patch.85e6017c4c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125853#discussion_r650359030
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/index/default.nix b/pkgs/development/ocaml-modules/index/default.nix
> @@ -1,34 +1,49 @@
> [...]
>  
>  buildDunePackage rec {
>    pname = "index";
> -  version = "1.3.0";
> +  version = "1.3.1";
>  
> -  minimumOCamlVersion = "4.08";
> +  src = fetchFromGitHub {

Please use `fetchurl` and the URL that was there before.
