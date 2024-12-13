From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-lolcat: init at 1.4
Date: Fri, 13 Dec 2024 18:53:53 +0000
Message-ID: <225482.rc1884355303@nixpkgs.nixlore.dev>
In-Reply-To: <225482.patch.a19df47131b3@nixpkgs.nixlore.dev>
References: <225482@nixpkgs.nixlore.dev> <225482.patch.a19df47131b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225482#discussion_r1884355303
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6407,6 +6407,8 @@ with pkgs;
>  
>    cloc = callPackage ../tools/misc/cloc { };
>  
> +  c-lolcat = callPackage ../tools/misc/c-lolcat { };
> +

New packages need to go into `pkgs/by-name` today.

```suggestion
```
