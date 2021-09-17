From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orjson: init at 3.6.3
Date: Fri, 17 Sep 2021 18:53:17 +0000
Message-ID: <137969.rc711281980@nixpkgs.nixlore.dev>
In-Reply-To: <137969.patch.4e2b70d84fc3@nixpkgs.nixlore.dev>
References: <137969@nixpkgs.nixlore.dev> <137969.patch.4e2b70d84fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137969#discussion_r711281980
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    inherit src;
> +    name = "${pname}-${version}";
> +    sha256 = "163rf8k7qb1whjf78i8v5dlyif1sgvd9xkj8li81j45abgzkq86w";
> +  };
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];

Getting a bit long
```suggestion
  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];
```
