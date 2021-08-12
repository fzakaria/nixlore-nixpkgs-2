From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Thu, 12 Aug 2021 09:47:14 +0000
Message-ID: <131526.rc687559706@nixpkgs.nixlore.dev>
In-Reply-To: <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r687559706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
> @@ -0,0 +1,89 @@
> [...]
> +      rev = "0bca6e76d24647427356dc242b0adbf3b5f1a8d9";
> +      sha256 = "1802rr14a03zl1wa5a0x1fa412kcvbgprgkadfj5s6s3agnn11rx";
> +    };
> +    buildInputs = [ zlib ];
> +  }); in
> +
> +assert blas.implementation == "openblas" && lapack.implementation == "openblas";
> +stdenv.mkDerivation rec {

```suggestion
assert blas.implementation == "openblas" && lapack.implementation == "openblas";

stdenv.mkDerivation rec {
```
