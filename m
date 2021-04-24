From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 24 Apr 2021 10:15:19 +0000
Message-ID: <120479.rc619639750@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.c2755427d67b@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.c2755427d67b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619639750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    nativeBuildInputs = [ setuptools ];
> +    buildInputs = [ pybind11 ];
> +    propagatedBuildInputs = [ numpy ];
> +
> +    # Some test failed, some passed...
> +    checkInputs = [ pytestCheckHook ];
> +    doCheck = false;

How many failed? Can we disable them? Why do they fail?
