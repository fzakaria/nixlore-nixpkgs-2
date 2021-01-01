From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycapnp fixes
Date: Fri, 01 Jan 2021 00:40:41 +0000
Message-ID: <108088.rc550712199@nixpkgs.nixlore.dev>
In-Reply-To: <108088.patch.3f7e68374158@nixpkgs.nixlore.dev>
References: <108088@nixpkgs.nixlore.dev> <108088.patch.3f7e68374158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108088#discussion_r550712199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkgconfig/default.nix b/pkgs/development/python-modules/pkgconfig/default.nix
> @@ -19,11 +19,9 @@ buildPythonPackage rec {
>  
>    checkInputs = [ nose ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  propagatedNativeBuildInputs = [ pkgconfig ];
>  
> -  checkPhase = ''
> -    nosetests

Why did you remove tests?
