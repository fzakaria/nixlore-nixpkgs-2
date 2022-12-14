From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.awkward: 1.10.2 -> 2.0.0
Date: Wed, 14 Dec 2022 06:04:57 +0000
Message-ID: <205965.rc1048053361@nixpkgs.nixlore.dev>
In-Reply-To: <205965.patch.d014abb57400@nixpkgs.nixlore.dev>
References: <205965@nixpkgs.nixlore.dev> <205965.patch.d014abb57400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205965#discussion_r1048053361
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
> @@ -1,40 +1,35 @@
> [...]
> +    hatch-fancy-pypi-readme
> +    hatchling
>    ];
>  
>    propagatedBuildInputs = [
> +    awkward-cpp
>      numpy
> -    setuptools

According to [this file](https://github.com/scikit-hep/awkward/blob/main/pyproject.toml#L42), `packaging` is needed and so is `typing-extensions` on Python < 3.11.
