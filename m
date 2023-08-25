From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.3.0 -> 4.2.0
Date: Fri, 25 Aug 2023 08:40:19 +0000
Message-ID: <251048.rc1305373084@nixpkgs.nixlore.dev>
In-Reply-To: <251048.rc1303928846@nixpkgs.nixlore.dev>
References: <251048@nixpkgs.nixlore.dev> <251048.rc1303928846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251048#discussion_r1305373084
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
> @@ -1,90 +1,100 @@
> [...]
>  , z3
> -, fmt_8
> -, suitesparse
>  }:
>  
>  let
> -  igraph' = igraph.overrideAttrs (old: rec {
> +  igraph' = igraph.overrideAttrs (final: prev: {

> They are aware, see [emsec/hal#487](https://github.com/emsec/hal/pull/487)

Thanks for the link :) @risicle could you mention this in a comment as well?
