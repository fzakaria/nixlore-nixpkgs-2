From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2020.3 -> 2021.7.0
Date: Tue, 08 Nov 2022 23:39:15 +0000
Message-ID: <195401.rc1017225600@nixpkgs.nixlore.dev>
In-Reply-To: <195401.patch.c738111c00ec@nixpkgs.nixlore.dev>
References: <195401@nixpkgs.nixlore.dev> <195401.patch.c738111c00ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195401#discussion_r1017225600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,88 +1,28 @@
> [...]
> +  nativeBuildInputs = [ cmake pkg-config ] ++ (lib.optionals stdenv.isDarwin [
>      fixDarwinDylibNames
> -  ];
> -
> -  makeFlags = lib.optionals stdenv.cc.isClang [
> -    "compiler=clang"
> -  ];
> +  ]);

```suggestion
```
