From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.js2py: 0.71 -> 0.74
Date: Tue, 24 Jan 2023 17:25:40 +0000
Message-ID: <211995.rc1085655411@nixpkgs.nixlore.dev>
In-Reply-To: <211995.patch.66aed058a644@nixpkgs.nixlore.dev>
References: <211995@nixpkgs.nixlore.dev> <211995.patch.66aed058a644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211995#discussion_r1085655411
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/js2py/default.nix b/pkgs/development/python-modules/js2py/default.nix
> @@ -1,20 +1,18 @@
> [...]
>  , six
>  , pyjsparser
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "js2py";
> -  version = "0.71";
> +  pname = "Js2Py";

`pname` should be normalized as it was.

```suggestion
  pname = "js2py";
```
