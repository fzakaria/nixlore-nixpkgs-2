From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: git-bug: 0.7.2 -> 0.8.0
Date: Fri, 09 Dec 2022 18:37:42 +0000
Message-ID: <205328.rc1044731516@nixpkgs.nixlore.dev>
In-Reply-To: <205328.patch.c4ab5a5c4efd@nixpkgs.nixlore.dev>
References: <205328@nixpkgs.nixlore.dev> <205328.patch.c4ab5a5c4efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205328#discussion_r1044731516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-bug/default.nix b/pkgs/applications/version-management/git-and-tools/git-bug/default.nix
> @@ -2,17 +2,17 @@
>  
>  buildGoModule rec {
>    pname = "git-bug";
> -  version = "0.7.2"; # the `rev` below pins the version of the source to get
> -  rev = "cc4a93c8ce931b1390c61035b888ad17110b7bd6";
> +  version = "0.8.0"; # the `rev` below pins the version of the source to get
> +  rev = "v0.8.0";

This rev is redundant and we can move this into fetchFromGitHub
