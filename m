From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonfield: init at 3.1.0
Date: Mon, 28 Dec 2020 01:42:39 +0000
Message-ID: <107536.rc549188263@nixpkgs.nixlore.dev>
In-Reply-To: <107536.patch.0cb6b25f5c20@nixpkgs.nixlore.dev>
References: <107536@nixpkgs.nixlore.dev> <107536.patch.0cb6b25f5c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107536#discussion_r549188263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3174,6 +3174,8 @@ in {
>  
>    jsondate = callPackage ../development/python-modules/jsondate { };
>  
> +  jsonfield = callPackage ../development/python-modules/jsonfield { };
> +
>    jsondiff = callPackage ../development/python-modules/jsondiff { };

```suggestion
  jsondiff = callPackage ../development/python-modules/jsondiff { };

  jsonfield = callPackage ../development/python-modules/jsonfield { };
```
