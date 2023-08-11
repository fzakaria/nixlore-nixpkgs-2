From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.ibis-framework: 5.1.0 -> 6.0.0
Date: Fri, 11 Aug 2023 09:49:54 +0000
Message-ID: <246170.rc1291134088@nixpkgs.nixlore.dev>
In-Reply-To: <246170.patch.d56d4dccecac@nixpkgs.nixlore.dev>
References: <246170@nixpkgs.nixlore.dev> <246170.patch.d56d4dccecac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246170#discussion_r1291134088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -60,99 +57,81 @@
> [...]
> -      url = "https://github.com/ibis-project/ibis/commit/009230421b2bc1f86591e8b850d37a489e8e4f06.patch";
> -      hash = "sha256-5NHkgc8d2bkOMpbY1vme1XgNfyHSr0f7BrR3JTTjjPI=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      poetry-core
> +    poetry-dynamic-versioning

That sounds like we maybe need to fix the python package version. Did you check if the version in the installed package is correct?
