From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fipy: 3.4.1 -> 3.4.2.1
Date: Tue, 06 Apr 2021 01:10:47 +0000
Message-ID: <116567.rc607421851@nixpkgs.nixlore.dev>
In-Reply-To: <116567.patch.b7afdff60331@nixpkgs.nixlore.dev>
References: <116567@nixpkgs.nixlore.dev> <116567.patch.b7afdff60331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116567#discussion_r607421851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fipy/default.nix b/pkgs/development/python-modules/fipy/default.nix
> @@ -18,41 +17,37 @@
> [...]
> +    matplotlib
> +    tkinter
> +    mpi4py
> +    future
> +    scikit-fmm
> +    openssh
> +  ] ++ lib.optionals isPy27 [ pysparse ]
> +    ++ lib.optionals (! stdenv.isDarwin) [ gmsh ];

```suggestion
  ++ lib.optionals (!stdenv.isDarwin) [ gmsh ];
```
