From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: 0.47.0 -> 0.53.0
Date: Fri, 21 Oct 2022 10:26:36 +0000
Message-ID: <195344.rc1001630424@nixpkgs.nixlore.dev>
In-Reply-To: <195344.rc991912975@nixpkgs.nixlore.dev>
References: <195344@nixpkgs.nixlore.dev> <195344.rc991912975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195344#discussion_r1001630424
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

https://github.com/NixOS/nixpkgs/pull/141471#discussion_r729309120
You suggested it to me when I first added LIGO
