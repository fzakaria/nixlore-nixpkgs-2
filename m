From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:01:21 +0000
Message-ID: <184394.rc1002809054@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.e395f1b0b86c@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.e395f1b0b86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r1002809054
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -3,16 +3,17 @@
> [...]
>  , cacert
> +, ocaml-crunch
>  }:
>  
>  coq.ocamlPackages.buildDunePackage rec {
>    pname = "ligo";
> -  version = "0.36.0";
> +  version = "0.47.0";

Can you bump ligo in another PR ?
