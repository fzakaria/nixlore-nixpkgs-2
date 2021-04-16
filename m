From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Fri, 16 Apr 2021 16:09:34 +0000
Message-ID: <115339.rc614960407@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.80efe007eb8d@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.80efe007eb8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r614960407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29013,11 +29013,18 @@ in
> [...]
> +        repo = "polyml";
> +        rev = "f86ae3dc168612d51e7a73fbe3b7e02cb3bc1bac";
> +        sha256 = "09f28jz6mnb4c0r1v57cwyw2vcwhdq57v6c5j8kwn2640cfl1gz7";
> +      };
>      });
>  
> -    java = openjdk11;
> +    java = openjdk15;

```suggestion
    java = openjdk16;
```

I think we no longer have openjdk15 available.
