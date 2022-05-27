From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyramid-jinja2: rename and diable failing tests
Date: Fri, 27 May 2022 17:23:08 +0000
Message-ID: <174750.rc883805112@nixpkgs.nixlore.dev>
In-Reply-To: <174750.patch.0829cadaabf2@nixpkgs.nixlore.dev>
References: <174750@nixpkgs.nixlore.dev> <174750.patch.0829cadaabf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174750#discussion_r883805112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7811,7 +7811,7 @@ in {
>  
>    pyramid_hawkauth = callPackage ../development/python-modules/pyramid_hawkauth { };
>  
> -  pyramid_jinja2 = callPackage ../development/python-modules/pyramid_jinja2 { };
> +  pyramid-jinja2 = callPackage ../development/python-modules/pyramid_jinja2 { };

```suggestion
  pyramid-jinja2 = callPackage ../development/python-modules/pyramid-jinja2 { };
```
