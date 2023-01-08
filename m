From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Sun, 08 Jan 2023 16:48:13 +0000
Message-ID: <209325.rc1064172207@nixpkgs.nixlore.dev>
In-Reply-To: <209325.rc1064139791@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.rc1064139791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1064172207
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix b/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix
> @@ -2,8 +2,6 @@
>  
>  { config, lib, pkgs, ... }:
>  
> -with lib;

I am talking about only about the files that remove `with lib;` and do nothing else BTW.
