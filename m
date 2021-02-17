From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Run git-init with --initial-branch=master
Date: Wed, 17 Feb 2021 00:55:13 +0000
Message-ID: <113313.rc577245904@nixpkgs.nixlore.dev>
In-Reply-To: <113313.patch.2aadb9a53d83@nixpkgs.nixlore.dev>
References: <113313@nixpkgs.nixlore.dev> <113313.patch.2aadb9a53d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113313#discussion_r577245904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -41,7 +41,7 @@ usage(){
>  Options:
>        --out path      Path where the output would be stored.
>        --url url       Any url understood by 'git clone'.
> -      --rev ref       Any sha1 or references (such as refs/heads/master)
> +      --rev ref       Any sha1 or references (such as refs/heads/main)

```suggestion
      --rev ref       Any sha1 or references (such as refs/heads/master)
```
