From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-schema: 2022.1 -> 2022.12
Date: Thu, 30 Mar 2023 14:30:53 +0000
Message-ID: <207866.rc1153355351@nixpkgs.nixlore.dev>
In-Reply-To: <207866.patch.e9b906ef3490@nixpkgs.nixlore.dev>
References: <207866@nixpkgs.nixlore.dev> <207866.patch.e9b906ef3490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207866#discussion_r1153355351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
> @@ -19,9 +20,14 @@ buildPythonPackage rec {
> [...]
> -    hash = "sha256-wwlXIM/eO3dII/qQpkAGLT3/15rBLi7ZiNtqYFf7Li4=";
> +    sha256 = "sha256-+wF6WdonZrkZEnlq/P6QeT3X7CMinxbapLa7q0t2zUc=";
>    };
>  
> +  patches = [
> +    # Change name of pylibfdt to libfdt
> +    ./fix_libfdt_name.patch
> +  ];

Can you upstream this?
