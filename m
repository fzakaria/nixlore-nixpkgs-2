From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 18:36:27 +0000
Message-ID: <243108.rc1261587292@nixpkgs.nixlore.dev>
In-Reply-To: <243108.rc1261555798@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev> <243108.rc1261555798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#discussion_r1261587292
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/before_after/default.nix b/pkgs/development/python-modules/before_after/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      url = "https://github.com/c-oreills/before_after/commit/cf3925148782c8c290692883d1215ae4d2c35c3c.diff";
> +      hash = "sha256-FYCpLxcOLolNPiKzHlgrArCK/QKCwzag+G74wGhK4dc=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/c-oreills/before_after/commit/11c0ecc7e8a2f90a762831e216c1bc40abfda43a.diff";
> +      hash = "sha256-8YJumF/U8H+hc7rLZLy3UhXHdYJmcuN+O8kMx8yqMJ0=";
> +    })
> +  ];

Added both pythonImportsCheck and enabled tests
