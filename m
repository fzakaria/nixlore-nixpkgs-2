From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda.cuda-{,library-}sample_*: Init at supported CUDA toolkit versions
Date: Fri, 12 Mar 2021 00:56:15 +0000
Message-ID: <115994.rc592835985@nixpkgs.nixlore.dev>
In-Reply-To: <115994.patch.23f815f12c6c@nixpkgs.nixlore.dev>
References: <115994@nixpkgs.nixlore.dev> <115994.patch.23f815f12c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115994#discussion_r592835985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -47,5 +47,7 @@ with pkgs;
>  
>    texlive = callPackage ./texlive {};
>  
> +  cuda = callPackage ./cuda {};

```suggestion
  cuda = callPackage ./cuda { };
```
