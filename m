From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 26 Mar 2021 17:01:13 +0000
Message-ID: <116570.rc602453931@nixpkgs.nixlore.dev>
In-Reply-To: <116570.patch.791fc803c7a2@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.patch.791fc803c7a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r602453931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5150,6 +5154,8 @@ in {
>  
>    plugwise = callPackage ../development/python-modules/plugwise { };
>  
> +  plum_py = callPackage ../development/python-modules/plum_py { };

```suggestion
  plum-py = callPackage ../development/python-modules/plum-py { };
```
