From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Wed, 13 Apr 2022 21:29:34 +0000
Message-ID: <168480.rc849914581@nixpkgs.nixlore.dev>
In-Reply-To: <168480.rc849462870@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev> <168480.rc849462870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#discussion_r849914581
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/textql/default.nix b/pkgs/development/tools/textql/default.nix
> @@ -1,27 +1,32 @@
> [...]
> -    sha256 = "1b61w4pc5gl7m12mphricihzq7ifnzwn0yyw3ypv0d0fj26h5hc3";
> +    rev    = "fca00ecc76c8d9891b195ad2c1359d39f0213604";
> +    sha256 = "1v1nq7q2jr7d7kimlbykmh9d73cw750ybcz7v7l091qxjsii3irm";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/dinedal/textql/commit/a0d7038c8c30671dfd618f47322814ab492c11a1.patch";

It'll be in the binary cache either way, so I don't really care, tbh.

The same diff can be gotten many ways, so how can we find a consensus here? I assume nixpkgs doesn't have a policy for this, despite there being dozens if not hundreds of occurrences of this throughout the codebase, as always?
