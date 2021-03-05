From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 15:16:44 +0000
Message-ID: <115189.rc588373155@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.0a13e98fe887@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.0a13e98fe887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r588373155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5024,6 +5026,8 @@ in {
>  
>    ply = callPackage ../development/python-modules/ply { };
>  
> +  plyer = callPackage ../development/python-modules/plyer {};

```suggestion
  plyer = callPackage ../development/python-modules/plyer { };
```
