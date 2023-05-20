From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Sat, 20 May 2023 18:32:43 +0000
Message-ID: <230370.rc1199645049@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1194917261@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1194917261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1199645049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    autoflake
> +    black
> +    isort
> +    pydantic
> +  ];

If you don't know the packages, you can give them a quick google and it should be rather obvious that they are linting.
