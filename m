From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 00:18:43 +0000
Message-ID: <155108.rc800254649@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800254649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +                            framed
> +                            enumitem
> +                            multirow
> +                            preprint; })
> +                      ];
> +
> +  buildInputs = [ bison blas flex fftw lapack suitesparse trilinos
> +                ] ++ lib.optionals withMPI [ mpi ];

```suggestion
  buildInputs = [
    bison blas flex fftw lapack suitesparse trilinos
  ] ++ lib.optionals withMPI [ mpi ];
```
