From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.13.1 -> 1.14.0 and optional ROCm support
Date: Thu, 16 Mar 2023 02:01:05 +0000
Message-ID: <221347.rc1137999288@nixpkgs.nixlore.dev>
In-Reply-To: <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
References: <221347@nixpkgs.nixlore.dev> <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221347#discussion_r1137999288
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -10,29 +11,24 @@ let
> [...]
> -      name = "binutils-2.39.patch";
> -      url = "https://github.com/openucx/ucx/commit/6b6128efd416831cec3a1820f7d1c8e648b79448.patch";
> -      sha256 = "sha256-ci00nZG8iOUEFXbmgr/5XkIfiw4eAAdG1wcEYjQSiT8=";
> -    })
> -  ];
> -
> -  nativeBuildInputs = [ autoreconfHook doxygen ];
> +  nativeBuildInputs = [ autoreconfHook doxygen pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook doxygen pkg-config ];
```
