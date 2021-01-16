From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Upgrade ocamlformat and ppxlib
Date: Sat, 16 Jan 2021 17:01:16 +0000
Message-ID: <109288.rc558963483@nixpkgs.nixlore.dev>
In-Reply-To: <109288.rc558909319@nixpkgs.nixlore.dev>
References: <109288@nixpkgs.nixlore.dev> <109288.rc558909319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109288#discussion_r558963483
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

Alright fair, bit annoying that this means we specify a few not strictly required buildInputs for 0.15.1, but doesn't matter too much I think.
