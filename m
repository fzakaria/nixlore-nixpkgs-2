From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.(datasette, mergedeep, asgi-csrf, starlette, httpx, httpcore): upgrades & new additions
Date: Tue, 01 Sep 2020 18:51:15 +0000
Message-ID: <96565.rc481358650@nixpkgs.nixlore.dev>
In-Reply-To: <96565.patch.0e7ca6016949@nixpkgs.nixlore.dev>
References: <96565@nixpkgs.nixlore.dev> <96565.patch.0e7ca6016949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96565#discussion_r481358650
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3587,6 +3591,8 @@ in {
>  
>    merkletools = callPackage ../development/python-modules/merkletools { };
>  
> +  mergedeep = callPackage ../development/python-modules/mergedeep { };
> +

should be switched
```suggestion
  mergedeep = callPackage ../development/python-modules/mergedeep { };

  merkletools = callPackage ../development/python-modules/merkletools { };

```
