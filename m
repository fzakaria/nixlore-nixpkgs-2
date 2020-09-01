From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.(datasette, mergedeep, asgi-csrf, starlette, httpx, httpcore): upgrades & new additions
Date: Tue, 01 Sep 2020 18:51:47 +0000
Message-ID: <96565.rc481358938@nixpkgs.nixlore.dev>
In-Reply-To: <96565.patch.0e7ca6016949@nixpkgs.nixlore.dev>
References: <96565@nixpkgs.nixlore.dev> <96565.patch.0e7ca6016949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96565#discussion_r481358938
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -379,6 +379,8 @@ in {
>  
>    asgiref = callPackage ../development/python-modules/asgiref { };
>  
> +  asgi-csrf = callPackage ../development/python-modules/asgi-csrf { };
> +

```suggestion
  asgi-csrf = callPackage ../development/python-modules/asgi-csrf { };

  asgiref = callPackage ../development/python-modules/asgiref { };

```
