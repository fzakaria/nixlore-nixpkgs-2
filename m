From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghdl: 1.0.0 -> 2.0.0
Date: Sat, 08 Oct 2022 11:36:14 +0000
Message-ID: <194947.rc990630859@nixpkgs.nixlore.dev>
In-Reply-To: <194947.patch.0d3debe506ae@nixpkgs.nixlore.dev>
References: <194947@nixpkgs.nixlore.dev> <194947.patch.0d3debe506ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194947#discussion_r990630859
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
> @@ -1,40 +1,62 @@
> [...]
>    patches = [
> -    # Allow compilation with GNAT 11, picked from master
> +    # https://github.com/ghdl/ghdl/issues/2056
>      (fetchpatch {
> -      name = "fix-gnat-11-compilation.patch";
> -      url = "https://github.com/ghdl/ghdl/commit/8356ea3bb4e8d0e5ad8638c3d50914b64fc360ec.patch";
> -      sha256 = "04pzn8g7xha8000wbjjmry6h1grfqyn3bjvj47hi4qwgl21wfjra";
> +      url = "https://github.com/ghdl/ghdl/commit/f8b87697e8b893b6293ebbfc34670c32bfb49397.patch";

```suggestion
      name = "fix-build-gcc-12.patch";
      url = "https://github.com/ghdl/ghdl/commit/f8b87697e8b893b6293ebbfc34670c32bfb49397.patch";
```
