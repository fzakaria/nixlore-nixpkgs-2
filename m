From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 18:05:41 +0000
Message-ID: <243108.rc1261551165@nixpkgs.nixlore.dev>
In-Reply-To: <243108.patch.d5f3f975a1af@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev> <243108.patch.d5f3f975a1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#discussion_r1261551165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1272,6 +1272,8 @@ self: super: with self; {
>  
>    beaker = callPackage ../development/python-modules/beaker { };
>  
> +  before_after = callPackage ../development/python-modules/before_after { };

```suggestion
  before-after = callPackage ../development/python-modules/before-after { };
```
we follow the package name normalization PEP, see python docs for details
