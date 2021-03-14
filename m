From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 05:41:06 +0000
Message-ID: <116283.rc593846430@nixpkgs.nixlore.dev>
In-Reply-To: <116283.patch.a6ada3b655b7@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.patch.a6ada3b655b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593846430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
> @@ -1,38 +1,50 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, clang-unwrapped 
>  , cmake
> -, llvmPackages
> -, libffi, libxml2, zlib
> -, withMan ? true
> +, libclang

```suggestion
, libclang
```
