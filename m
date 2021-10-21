From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 11:33:46 +0000
Message-ID: <142301.rc733584388@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.fdaaa8f13aa3@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.fdaaa8f13aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r733584388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
> @@ -13,10 +13,14 @@ buildPythonPackage {
>    '';
>  
>    propagatedBuildInputs = [
> -    cffi
>      future
> +    cffi

```suggestion
    cffi
    future
```
