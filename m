From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachecontrol: 0.12.6 -> 0.12.8
Date: Sun, 31 Oct 2021 13:04:36 +0000
Message-ID: <143986.rc739808359@nixpkgs.nixlore.dev>
In-Reply-To: <143986.patch.ff3a4fd57c67@nixpkgs.nixlore.dev>
References: <143986@nixpkgs.nixlore.dev> <143986.patch.ff3a4fd57c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143986#discussion_r739808359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
> @@ -1,34 +1,46 @@
> [...]
> +, requests
>  }:
>  
>  buildPythonPackage rec {
> -  version = "0.12.6";
> -  pname = "CacheControl";
> +  version = "0.12.8";
> +  pname = "cachecontrol";

```suggestion
  pname = "cachecontrol";
  version = "0.12.8";
```
