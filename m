From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers
Date: Thu, 04 Mar 2021 01:03:59 +0000
Message-ID: <115028.rc586931069@nixpkgs.nixlore.dev>
In-Reply-To: <115028.r603588121@nixpkgs.nixlore.dev>
References: <115028@nixpkgs.nixlore.dev> <115028.r603588121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115028#discussion_r586931069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -46,7 +60,7 @@ stdenv.mkDerivation rec {
>      rm test/issue990-download-optional-selected.sh
>      rm test/issue877-auto-fetch-package-on-run.sh
>      rm test/issue1037-better-dependency-messages.sh
> -    rm test/issue1040-run-with-ver.sh
> +    # rm test/issue1040-run-with-ver.sh

```suggestion
```

Please remove all commented lines and -f from rm. Otherwise we won't notice if a file is removed.
