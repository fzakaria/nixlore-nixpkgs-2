From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 11:34:16 +0000
Message-ID: <142301.rc733584719@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.3839065f738a@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.3839065f738a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r733584719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
> @@ -21,9 +21,11 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      lxml pycryptodomex construct
> -    argon2_cffi python-dateutil future
> +    python-dateutil future argon2_cffi

```suggestion
    argon2_cffi python-dateutil future
```
