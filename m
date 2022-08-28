From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sun, 28 Aug 2022 15:52:46 +0000
Message-ID: <186112.rc956748398@nixpkgs.nixlore.dev>
In-Reply-To: <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r956748398
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mariadb-connector-c
> +    bison
> +    flex
> +  ];
> +
> +  preHook = ''
> +    export COLUMNAR_LOCATOR="SOURCE_DIR ${columnar}"
> +  '';

```suggestion
  COLUMNAR_LOCATOR = "SOURCE_DIR ${columnar}";
```
