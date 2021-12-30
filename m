From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 30 Dec 2021 13:45:21 +0000
Message-ID: <119719.rc776732067@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r776732067
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8311,6 +8317,10 @@ in {
>  
>    seabreeze = callPackage ../development/python-modules/seabreeze { };
>  
> +  seahub = callPackage ../development/python-modules/seahub { };
> +
> +  seaserv = toPythonModule pkgs.seafile-server;

This is garbage. Remove immediately!
EDIT: Use the correct version of Python instead.
