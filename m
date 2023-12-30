From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Sat, 30 Dec 2023 00:25:27 +0000
Message-ID: <253179.rc1438447090@nixpkgs.nixlore.dev>
In-Reply-To: <253179.r1799261106@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.r1799261106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1438447090
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39059,6 +39059,11 @@ with pkgs;
>  
>    raxml-mpi = raxml.override { useMpi = true; };
>  
> +  salmon = callPackage ../by-name/sa/salmon/package.nix {
> +    # requires static boost
> +    boost = boost.override { enableShared = false; enabledStatic = true; };
> +  };
> +

```suggestion
```
