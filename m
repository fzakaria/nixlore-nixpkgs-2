From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sat, 10 Sep 2022 01:35:48 +0000
Message-ID: <186112.rc967562637@nixpkgs.nixlore.dev>
In-Reply-To: <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r967562637
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mariadb.client
> +    mariadb-connector-c
> +  ];
> +
> +  COLUMNAR_LOCATOR = "SOURCE_DIR ${columnar}";
> +
> +  postUnpack = ''
> +    LIBS_BUNDLE="$NIX_BUILD_TOP/bundle";

```suggestion
    LIBS_BUNDLE="$NIX_BUILD_TOP/bundle"
```
