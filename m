From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sat, 24 Dec 2022 01:28:17 +0000
Message-ID: <146583.rc1056711144@nixpkgs.nixlore.dev>
In-Reply-To: <146583.patch.f80b12804b55@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.patch.f80b12804b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r1056711144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -39,6 +40,10 @@ let
>    version = "22.2.2";
>    branch  = versions.major version;
>  
> +  # We cannot set this in `callPackage` arguments of `all-packages.nix`.
> +  # Or LLVM packages will not be splited.

```suggestion
  # Or LLVM packages will not be spliced.
```
