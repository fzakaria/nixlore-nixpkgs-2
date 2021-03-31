From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Wed, 31 Mar 2021 17:30:42 +0000
Message-ID: <118000.rc605089454@nixpkgs.nixlore.dev>
In-Reply-To: <118000.patch.155f9f8e0a51@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev> <118000.patch.155f9f8e0a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#discussion_r605089454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "julia";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
> +    sha256 = src_sha256;

```suggestion
    sha256 = "14qhd0vp2y9c6126niz37vkz3n7skd6h565fai3khhd0li63vka6";
```
