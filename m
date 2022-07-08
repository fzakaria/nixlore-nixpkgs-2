From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 08 Jul 2022 18:39:27 +0000
Message-ID: <177240.rc917058315@nixpkgs.nixlore.dev>
In-Reply-To: <177240.patch.23b77ecc9432@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.patch.23b77ecc9432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917058315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation {
>    CLANG_INSTALL_DIR = llvmPackages.libclang.out;
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ llvmPackages.libclang python qt5.qtbase qt5.qtxmlpatterns ];
> +  buildInputs = [ llvmPackages.libclang python pythonPackages.setuptools qt5.qtbase qt5.qtxmlpatterns ];

```suggestion
  buildInputs = [ llvmPackages.libclang python python.pkgs.setuptools qt5.qtbase qt5.qtxmlpatterns ];
```
