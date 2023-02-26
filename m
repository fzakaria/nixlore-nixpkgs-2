From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sphinx: 5.3.0 -> 6.1.3
Date: Sun, 26 Feb 2023 13:08:50 +0000
Message-ID: <210338.rc1118082941@nixpkgs.nixlore.dev>
In-Reply-To: <210338@nixpkgs.nixlore.dev>
References: <210338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210338#discussion_r1118082941
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -32,33 +28,35 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "sphinx";
> -  version = "5.3.0";
> -  format = "pyproject";
> +  version = "6.1.3";
> +  format = "flit";

```suggestion
  format = "pyproject";
```

Please roll that back. We are going to deprecate the `flit` format.
