From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Sun, 05 Mar 2023 14:39:08 +0000
Message-ID: <217517.rc1125678235@nixpkgs.nixlore.dev>
In-Reply-To: <217517.rc1113798595@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.rc1113798595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1125678235
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pytest
> +    pytest-mock
> +    R
> +  ];
> +
> +  checkPhase = ''
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${pkgs.R}/lib/R/lib
> +    pytest

Going to mark this as resolved as well, I don't think there's much to be gained by changing this.
