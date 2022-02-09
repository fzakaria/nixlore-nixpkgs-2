From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Wed, 09 Feb 2022 11:36:06 +0000
Message-ID: <155108.rc802568198@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r802568198
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +        enumitem
> +        multirow
> +        preprint;
> +      })
> +  ];
> +
> +  buildInputs = [
> +    bison blas flex fftw lapack suitesparse trilinos

```suggestion
    bison
    blas
    flex
    fftw
    lapack
    suitesparse
    trilinos
```
