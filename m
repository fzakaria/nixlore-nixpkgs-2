From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sunpy: add missing dependency on setuptools-scm
Date: Mon, 05 Apr 2021 03:45:36 +0000
Message-ID: <118546.rc606904584@nixpkgs.nixlore.dev>
In-Reply-To: <118546.patch.b305c971a7c7@nixpkgs.nixlore.dev>
References: <118546@nixpkgs.nixlore.dev> <118546.patch.b305c971a7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118546#discussion_r606904584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
> @@ -38,6 +39,7 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [
> +    setuptools_scm

```suggestion
    setuptools-scm
```
