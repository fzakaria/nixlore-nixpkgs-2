From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Fri, 01 Apr 2022 20:55:45 +0000
Message-ID: <120479.rc840913576@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc837704690@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc837704690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r840913576
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/default.nix b/pkgs/development/python-modules/mapbox-earcut/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    };
> +
> +    buildInputs = [ setuptools pybind11 ];
> +
> +    propagatedBuildInputs = [ numpy ];
> +
> +    disabledTests = [
> +      "test_end_index_too_large"

obsolete due to 394926c1663e04d32d6f24a448fe8fb246daded2 and 747e63a9243e3031fb2159f8fca393d590fe7d29
