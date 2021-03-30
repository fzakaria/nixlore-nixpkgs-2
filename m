From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 07:51:58 +0000
Message-ID: <118000.rc603863790@nixpkgs.nixlore.dev>
In-Reply-To: <118000.patch.155f9f8e0a51@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev> <118000.patch.155f9f8e0a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#discussion_r603863790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [blas lapack libunwind utf8proc]
> +                ++ lib.optionals stdenv.isDarwin [CoreServices ApplicationServices];
> +
> +  nativeBuildInputs = [cmake curl gfortran m4 makeWrapper patchelf perl python3 which];

```suggestion
  nativeBuildInputs = [ cmake curl gfortran m4 makeWrapper patchelf perl python3 which ];
```
