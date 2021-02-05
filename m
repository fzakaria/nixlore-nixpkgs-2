From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: 2020-08-04 -> 2020-12-18
Date: Fri, 05 Feb 2021 10:15:31 +0000
Message-ID: <111976.rc570862114@nixpkgs.nixlore.dev>
In-Reply-To: <111976.patch.c20b92e21f70@nixpkgs.nixlore.dev>
References: <111976@nixpkgs.nixlore.dev> <111976.patch.c20b92e21f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111976#discussion_r570862114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3504,9 +3504,9 @@ in {
>  
>    kmapper = callPackage ../development/python-modules/kmapper { };
>  
> -  kmsxx = toPythonModule ((callPackage ../development/libraries/kmsxx {
> -    inherit (pkgs.kmsxx) stdenv;
> -    inherit (pkgs) pkg-config;
> +  kmsxx = toPythonModule ((pkgs.callPackage ../development/libraries/kmsxx {

I am not sure if this mixes python versions. @jonringer
