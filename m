From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproc: init at 14.1.0
Date: Tue, 09 Feb 2021 00:06:05 +0000
Message-ID: <98873.rc572464855@nixpkgs.nixlore.dev>
In-Reply-To: <98873.patch.4945d3ab7a54@nixpkgs.nixlore.dev>
References: <98873@nixpkgs.nixlore.dev> <98873.patch.4945d3ab7a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98873#discussion_r572464855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/reproc/default.nix b/pkgs/development/libraries/reproc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DREPROC++=ON"
> +    "-DREPROC_TEST=ON"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

stdenv.lib got recently deprecated.
