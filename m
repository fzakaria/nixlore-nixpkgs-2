From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyrr: 0.10.3 -> unstable-2022-07-22
Date: Fri, 24 Mar 2023 17:33:08 +0000
Message-ID: <221879.rc1147883356@nixpkgs.nixlore.dev>
In-Reply-To: <221879.patch.cb619a09e024@nixpkgs.nixlore.dev>
References: <221879@nixpkgs.nixlore.dev> <221879.patch.cb619a09e024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221879#discussion_r1147883356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrr/default.nix b/pkgs/development/python-modules/pyrr/default.nix
> @@ -1,18 +1,20 @@
> [...]
>  , multipledispatch
>  , numpy
>  }:
>  
>  buildPythonPackage rec {
> -  version = "0.10.3";
>    pname = "pyrr";
> +  version = "2022-07-22";

```suggestion
  version = "unstable-2022-07-22";
```
