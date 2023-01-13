From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:36:08 +0000
Message-ID: <209325.rc1069382961@nixpkgs.nixlore.dev>
In-Reply-To: <209325.rc1064139791@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.rc1064139791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069382961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix b/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix
> @@ -2,8 +2,6 @@
>  
>  { config, lib, pkgs, ... }:
>  
> -with lib;

Yes, same idea from me. If we can remove a ``with`` anywhere without having regressions we can immediately merge it. This can also be done treewide to make mistakes in commits unlikely.

This change is uncontroversial for me
