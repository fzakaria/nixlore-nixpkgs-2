From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Upgrade ocamlformat and ppxlib
Date: Sat, 16 Jan 2021 14:40:42 +0000
Message-ID: <109288.rc558909319@nixpkgs.nixlore.dev>
In-Reply-To: <109288.patch.b3da48eceb4b@nixpkgs.nixlore.dev>
References: <109288@nixpkgs.nixlore.dev> <109288.patch.b3da48eceb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109288#discussion_r558909319
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -39,7 +41,23 @@ buildDunePackage rec {
>    useDune2 = true;
>  
>    buildInputs =
> -    if lib.versionAtLeast version "0.14"
> +    if lib.versionAtLeast version "0.15.1"

Any special reason for having 0.15.0 and 0.15.1?
