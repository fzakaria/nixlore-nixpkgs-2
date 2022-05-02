From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.preprocess-cancellation: Fetch from PyPi
Date: Mon, 02 May 2022 14:01:22 +0000
Message-ID: <171190.rc862871932@nixpkgs.nixlore.dev>
In-Reply-To: <171190.patch.03cac69a04d7@nixpkgs.nixlore.dev>
References: <171190@nixpkgs.nixlore.dev> <171190.patch.03cac69a04d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171190#discussion_r862871932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/preprocess-cancellation/default.nix b/pkgs/development/python-modules/preprocess-cancellation/default.nix
> @@ -1,26 +1,20 @@
> [...]
> +    hash = "sha256-62hJTjXAof6DcW8qFOErPhze35RYdSvhys4A+UTZB2A=";
>    };
>  
> -  nativeBuildInputs = [ poetry-core ];
> -
>    propagatedBuildInputs = [ shapely ];
>  
> -  checkInputs = [ pytestCheckHook pytest-cov ];

We want to run tests, not cov, so this is a deterioration.
