From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Thu, 24 Aug 2023 22:58:17 +0000
Message-ID: <247022.c1692519576@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1692519576
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6 packages failed to build:
> 
>     * ocamlPackages.biocaml
> 
>     * ocamlPackages.bistro
> 
>     * ocamlPackages.cfstream
> 
>     * ocamlPackages.magic-trace
> 
>     * ocamlPackages.phylogenetics
> 
>     * ocamlPackages.tls-async

Working on getting these to compile. `bistro` and `cfstream` were fairly easy to fix. `biocaml` is proving to be a lot of work, I'll probably just move it under `janeStreet_0_15` just like I did for `bap`.
