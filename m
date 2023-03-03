From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Fri, 03 Mar 2023 21:41:05 +0000
Message-ID: <217517.rc1125038948@nixpkgs.nixlore.dev>
In-Reply-To: <217517.patch.73f2d0074aa0@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.patch.73f2d0074aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1125038948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest
> +    pytest-mock
> +    R
> +  ];
> +
> +  checkPhase = ''
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${R}/lib/R/lib

Then this should be moved to preCheck
