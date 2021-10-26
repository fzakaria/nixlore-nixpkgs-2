From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 15:35:46 +0000
Message-ID: <142950.rc736674087@nixpkgs.nixlore.dev>
In-Reply-To: <142950.rc736464528@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.rc736464528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736674087
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mirage-crypto-rng
> +    pecu
> +    prettym
> +    ptime
> +    rosetta
> +    rresult
> +    unstrctrd
> +    uutf

`mrmime`'s META requires `unstrctrd.parser`. As I have not defined an individual package for `unstrctrd.parser`, I think `angstrom` will have to be propagated too. I have updated the PR accordingly.
