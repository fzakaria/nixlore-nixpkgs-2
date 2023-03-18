From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy3Packages.greenlet: Set null for pypi; pypy3Packages.six: Disable failing test
Date: Sat, 18 Mar 2023 14:08:47 +0000
Message-ID: <221792.rc1141024841@nixpkgs.nixlore.dev>
In-Reply-To: <221792.patch.63a3c7c63669@nixpkgs.nixlore.dev>
References: <221792@nixpkgs.nixlore.dev> <221792.patch.63a3c7c63669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221792#discussion_r1141024841
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4180,7 +4180,8 @@ self: super: with self; {
>  
>    greeneye-monitor = callPackage ../development/python-modules/greeneye-monitor { };
>  
> -  greenlet = callPackage ../development/python-modules/greenlet { };
> +  # built-in for pypi

```suggestion
  # built-in for pypy
```
