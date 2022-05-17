From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cgal: init at unstable-20220516
Date: Tue, 17 May 2022 05:42:18 +0000
Message-ID: <173278.rc874388299@nixpkgs.nixlore.dev>
In-Reply-To: <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
References: <173278@nixpkgs.nixlore.dev> <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278#discussion_r874388299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-DPYTHON_OUTDIR_PREFIX=${placeholder "out"}/${python3.sitePackages}/CGAL"
> +  ];
> +
> +  meta = with lib; {
> +    description = "CGAL bindings using SWIG";
> +    homepage = "https://github.com/CGAL/cgal-swig-bindings";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

```suggestion
```
not needed for Python packages.
