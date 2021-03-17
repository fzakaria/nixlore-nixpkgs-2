From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Wed, 17 Mar 2021 20:59:13 +0000
Message-ID: <116646.rc596378020@nixpkgs.nixlore.dev>
In-Reply-To: <116646.r614779117@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev> <116646.r614779117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#discussion_r596378020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/llvm.nix b/pkgs/development/compilers/llvm/12/llvm.nix
> @@ -0,0 +1,188 @@
> [...]
> +} // lib.optionalAttrs enableManpages {
> +  pname = "llvm-manpages";
> +
> +  buildPhase = ''
> +    make docs-llvm-man
> +  '';
> +
> +  propagatedBuildInputs = [];

```suggestion
```
