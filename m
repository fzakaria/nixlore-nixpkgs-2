From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectra: init at 1.0.1
Date: Wed, 17 Aug 2022 15:26:36 +0000
Message-ID: <187056.rc948101345@nixpkgs.nixlore.dev>
In-Reply-To: <187056.patch.7002f2f3c8c8@nixpkgs.nixlore.dev>
References: <187056@nixpkgs.nixlore.dev> <187056.patch.7002f2f3c8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187056#discussion_r948101345
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spectra/default.nix b/pkgs/development/libraries/spectra/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  propagatedBuildInputs = [ eigen ];
> +
> +  meta = with lib; {
> +    homepage = "https://spectralib.org/";
> +    description = "Spectra stands for Sparse Eigenvalue Computation Toolkit as a Redesigned ARPACK. It is a C++ library for large scale eigenvalue problems, built on top of Eigen, an open source linear algebra library.";

```suggestion
    description = "A C++ library for large scale eigenvalue problems, built on top of Eigen";
```
