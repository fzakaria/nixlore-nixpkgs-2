From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/teams: add gcc
Date: Fri, 30 Apr 2021 13:10:25 +0000
Message-ID: <121135.rc623864834@nixpkgs.nixlore.dev>
In-Reply-To: <121135.patch.841cee208f9a@nixpkgs.nixlore.dev>
References: <121135@nixpkgs.nixlore.dev> <121135.patch.841cee208f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121135#discussion_r623864834
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -70,6 +70,14 @@ with lib.maintainers; {
> [...]
>    };
>  
> +  gcc = {
> +    members = [
> +      synthetica
> +      vcunat
> +    ];
> +    scope = "Maitain GCC (GNU Compiler Collection) compilers";

Oops
```suggestion
    scope = "Maintain GCC (GNU Compiler Collection) compilers";
```
