From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia-plotter: init
Date: Sun, 01 Aug 2021 10:49:03 +0000
Message-ID: <132215.rc680491825@nixpkgs.nixlore.dev>
In-Reply-To: <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
References: <132215@nixpkgs.nixlore.dev> <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132215#discussion_r680491825
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/default.nix b/pkgs/applications/blockchains/chia-plotter/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs = [ libsodium.dev ];
> +
> +  cmakeFlags = [
> +    "-DARITH=easy"
> +    "-DBUILD_BLS_PYTHON_BINDINGS=false"
> +    "-DBUILD_BLS_TESTS=false"
> +    "-DBUILD_BLS_BENCHMARKS=false"
> +  "-DCMAKE_CXX_FLAGS = '-O3 -fmax-errors=1'"

```suggestion
  "-DCMAKE_CXX_FLAGS='-O3 -fmax-errors=1'"
```
