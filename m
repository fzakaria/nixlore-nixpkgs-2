From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl 2.1.1: Remove debug output
Date: Wed, 17 Feb 2021 02:29:11 +0000
Message-ID: <113132.rc577282566@nixpkgs.nixlore.dev>
In-Reply-To: <113132.patch.f07d280e9f1e@nixpkgs.nixlore.dev>
References: <113132@nixpkgs.nixlore.dev> <113132.patch.f07d280e9f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113132#discussion_r577282566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/2.1.1.nix b/pkgs/development/compilers/sbcl/2.1.1.nix
> @@ -20,11 +20,7 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [texinfo];
>  
> -  patchPhase = ''
> -    echo '"${version}.nixos"' > version.lisp-expr
> -
> -    pwd
> -
> +  postpatch = ''

```suggestion
  postPatch = ''
```
