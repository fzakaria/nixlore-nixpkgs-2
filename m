From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 29 Mar 2022 16:59:29 +0000
Message-ID: <120479.rc837705499@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.c2755427d67b@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.c2755427d67b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r837705499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "skogler";
> +    repo = "mapbox_earcut_python";
> +    rev = "257c2c82819acf72b2b757f200c160e55b9427fc";
> +    sha256 = "14z2vj13a1qcaqc6jvg00f367la5470bclvfi9mmlvpac3hhhywd";
> +    };
> +
> +    buildInputs = [ setuptools pybind11 ];

```suggestion
  nativeBuildInputs = [ setuptools ];

    buildInputs = [ pybind11 ];
```
