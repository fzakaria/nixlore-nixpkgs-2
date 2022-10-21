From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: 0.47.0 -> 0.53.0
Date: Fri, 21 Oct 2022 09:50:07 +0000
Message-ID: <195344.rc1001598148@nixpkgs.nixlore.dev>
In-Reply-To: <195344.rc991912975@nixpkgs.nixlore.dev>
References: <195344@nixpkgs.nixlore.dev> <195344.rc991912975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195344#discussion_r1001598148
X-GitHub-Login: vbgl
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

Why was this constraint there in the first place? (i.e., why do we care that Coq and ligo are built with the same OCaml?)
