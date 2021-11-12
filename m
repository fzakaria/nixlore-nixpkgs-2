From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Fri, 12 Nov 2021 22:40:22 +0000
Message-ID: <135881.rc748624813@nixpkgs.nixlore.dev>
In-Reply-To: <135881.patch.d03a07d5a74e@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.patch.d03a07d5a74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r748624813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -112,6 +114,11 @@ init_remote(){
>      local url=$1
>      clean_git init --initial-branch=master
>      clean_git remote add origin "$url"
> +    if [ -n "$sparseCheckout" ]
> +    then

```suggestion
    if [ -n "$sparseCheckout" ]; then
```
