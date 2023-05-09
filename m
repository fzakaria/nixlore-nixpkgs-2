From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3d: rename kube3d to k3d
Date: Tue, 09 May 2023 21:07:06 +0000
Message-ID: <172340.rc1189132659@nixpkgs.nixlore.dev>
In-Reply-To: <172340.patch.c69ca316dccb@nixpkgs.nixlore.dev>
References: <172340@nixpkgs.nixlore.dev> <172340.patch.c69ca316dccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172340#discussion_r1189132659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -769,7 +769,9 @@ mapAliases ({
>  
>    ### K ###
>  
> -  k3d = throw "k3d has been removed because it was broken and has seen no release since 2016"; # Added 2022-01-04
> +  # k3d was a 3d editing software k-3d - "k3d has been removed because it was broken and has seen no release since 2016" Added 2022-01-04
> +  # now kube3d/k3d will take it's place

This comment wouldn't have been necessary.

```suggestion
```
