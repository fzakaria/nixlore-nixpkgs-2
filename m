From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sat, 16 Apr 2022 21:10:53 +0000
Message-ID: <164982.rc851671370@nixpkgs.nixlore.dev>
In-Reply-To: <164982.patch.b0de2214e5d1@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.patch.b0de2214e5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r851671370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11896,6 +11896,10 @@ with pkgs;
>      jdk = jdk8;
>    };
>  
> +  alan = callPackage ../development/compilers/alan { };
> +
> +  alan2 = callPackage ../development/compilers/alan2 { };

```suggestion
  alan_2 = callPackage ../development/compilers/alan/2.nix { };
```
