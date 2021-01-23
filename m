From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.1 -> 11.1.0
Date: Sat, 23 Jan 2021 23:33:31 +0000
Message-ID: <110631.rc563212829@nixpkgs.nixlore.dev>
In-Reply-To: <110631@nixpkgs.nixlore.dev>
References: <110631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110631#discussion_r563212829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/openmp.nix b/pkgs/development/compilers/llvm/10/openmp.nix
> @@ -1,4 +1,4 @@
> -{ stdenv
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
