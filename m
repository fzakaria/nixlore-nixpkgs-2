From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.stdint: 0.6.0 -> 0.7.0
Date: Thu, 21 Jan 2021 19:26:46 +0000
Message-ID: <106072.rc562141600@nixpkgs.nixlore.dev>
In-Reply-To: <106072.patch.cc70e2ef6cad@nixpkgs.nixlore.dev>
References: <106072@nixpkgs.nixlore.dev> <106072.patch.cc70e2ef6cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106072#discussion_r562141600
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdint/default.nix b/pkgs/development/ocaml-modules/stdint/default.nix
> @@ -2,15 +2,15 @@
> [...]
>  buildDunePackage rec {
>    pname = "stdint";
> -  version = "0.6.0";
> +  version = "0.7.0";
>  
>    minimumOCamlVersion = "4.07";
>  
>    src = fetchFromGitHub {

Should use `fetchurl` and the release tarball.
