From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Sun, 19 Sep 2021 07:49:06 +0000
Message-ID: <138479.rc711701469@nixpkgs.nixlore.dev>
In-Reply-To: <138479.patch.7d38eec7c557@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.patch.7d38eec7c557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711701469
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18447,6 +18447,8 @@ with pkgs;
>  
>    proj = callPackage ../development/libraries/proj { };
>  
> +  proj7 = callPackage ../development/libraries/proj/7.nix { };

Should this be called
```suggestion
  proj_7 = callPackage ../development/libraries/proj/7.nix { };
```
and should I use
```suggestion
  proj7 = proj.overrideAttrs (...)
```
instead?
