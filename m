From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 27 Mar 2022 20:56:44 +0000
Message-ID: <120479.rc835961473@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc787768258@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc787768258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r835961473
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    };
> +
> +    nativeBuildInputs = [ setuptools pybind11 ];
> +    propagatedBuildInputs = [ numpy ];
> +
> +    # Some test failed, some passed...
> +    checkInputs = [ pytestCheckHook ];
> +    doCheck = false;

yes -> c04fc24542ff1bac9c1b909df24ea98e3a3fbce7
