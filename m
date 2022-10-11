From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: 0.47.0 -> 0.53.0
Date: Tue, 11 Oct 2022 07:30:50 +0000
Message-ID: <195344.rc991912975@nixpkgs.nixlore.dev>
In-Reply-To: <195344.patch.ec829e6dcbe7@nixpkgs.nixlore.dev>
References: <195344@nixpkgs.nixlore.dev> <195344.patch.ec829e6dcbe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195344#discussion_r991912975
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -2,41 +2,46 @@
> [...]
>  , coq
> +, ocamlPackages
>  , cacert
>  , ocaml-crunch
>  }:
>  
> -coq.ocamlPackages.buildDunePackage rec {
> +ocamlPackages.buildDunePackage rec {

LIGO needs 4.14 compiler and I'm not sure how to do that using the Coq OCaml
