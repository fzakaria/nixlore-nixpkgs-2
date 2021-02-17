From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Run git-init with --initial-branch=master
Date: Wed, 17 Feb 2021 00:55:19 +0000
Message-ID: <113313.rc577245931@nixpkgs.nixlore.dev>
In-Reply-To: <113313.patch.2aadb9a53d83@nixpkgs.nixlore.dev>
References: <113313@nixpkgs.nixlore.dev> <113313.patch.2aadb9a53d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113313#discussion_r577245931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -105,7 +105,7 @@ fi
>  
>  init_remote(){
>      local url=$1
> -    clean_git init
> +    clean_git init --initial-branch=main

```suggestion
    clean_git init --initial-branch=master
```
