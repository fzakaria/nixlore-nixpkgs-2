From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 27 Apr 2021 11:58:05 +0000
Message-ID: <120479.rc621138264@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc619640080@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc619640080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r621138264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  # inputs only needed during build
> +  nativeBuildInputs = [
> +    pkg-config
> +    setuptools
> +    cython
> +  ];
> +
> +  # non-python deps

Those comments don't add any value to the package. We are in the pythonPackage part of nixpkgs and every package here is either a pythonPackage or a build/runtime dependency.
