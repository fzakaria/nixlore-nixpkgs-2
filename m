From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.igraph: 0.10.8 -> 0.11.2
Date: Sun, 15 Oct 2023 20:18:22 +0000
Message-ID: <261021.rc1359943752@nixpkgs.nixlore.dev>
In-Reply-To: <261021.patch.7a02015c71cb@nixpkgs.nixlore.dev>
References: <261021@nixpkgs.nixlore.dev> <261021.patch.7a02015c71cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261021#discussion_r1359943752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/igraph/default.nix b/pkgs/development/python-modules/igraph/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "igraph";
> -  version = "0.10.8";
> +  version = "0.11.2";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
