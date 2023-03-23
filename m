From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 17:17:46 +0000
Message-ID: <222273.rc1146524774@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.5e8008a536ae@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.5e8008a536ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146524774
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -286,11 +291,27 @@ in buildPythonPackage rec {
> [...]
>      pyyaml
> +
> +    # From install_requires:
> +    filelock
>      typing-extensions
> +    sympy
> +    networkx
> +    jinja2

nit: alphabetize
