From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Sun, 21 Aug 2022 02:03:41 +0000
Message-ID: <187533.rc950774202@nixpkgs.nixlore.dev>
In-Reply-To: <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev> <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r950774202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    jinja2
> +    isort
> +  ];
> +
> +  pythonImportsCheck = [ "betterproto" ];
> +
> +  # Most of the tests require code generation with the
> +  # protoc-gen-python_betterproto script defined by the package and thus not

The package is installed before running tests so that script should be available.
