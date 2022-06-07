From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.validphys2: add missing dependencies
Date: Tue, 07 Jun 2022 19:54:28 +0000
Message-ID: <176734.rc891654444@nixpkgs.nixlore.dev>
In-Reply-To: <176734.patch.21a7d22546e6@nixpkgs.nixlore.dev>
References: <176734@nixpkgs.nixlore.dev> <176734.patch.21a7d22546e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176734#discussion_r891654444
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validphys2/default.nix b/pkgs/development/python-modules/validphys2/default.nix
> @@ -1,7 +1,13 @@
>  { lib
>  , buildPythonPackage
> +, lhapdf
>  , nnpdf
> +, pandoc

```suggestion
```
or patch in the path path to the pandoc executable.
