From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: 0.47.0 -> 0.53.0
Date: Tue, 11 Oct 2022 07:32:37 +0000
Message-ID: <195344.rc991914615@nixpkgs.nixlore.dev>
In-Reply-To: <195344.patch.ec829e6dcbe7@nixpkgs.nixlore.dev>
References: <195344@nixpkgs.nixlore.dev> <195344.patch.ec829e6dcbe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195344#discussion_r991914615
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -80,23 +90,23 @@ coq.ocamlPackages.buildDunePackage rec {
> [...]
>      cacert
> -    coq.ocamlPackages.ca-certs
> +    ocamlPackages.ca-certs
>    ];
>  
>    doCheck = false; # Tests fail, but could not determine the reason
>  
> -  patches = [ ./ligo.patch ]; # fix for core >= 0.15.0

Hoping that we land https://gitlab.com/ligolang/ligo/-/merge_requests/2061 before the release, I'm working with the devs to make it happen.
