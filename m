From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Sat, 13 Nov 2021 03:31:44 +0000
Message-ID: <135881.rc748675659@nixpkgs.nixlore.dev>
In-Reply-To: <135881.rc748624813@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.rc748624813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r748675659
X-GitHub-Login: azuwis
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

Done
