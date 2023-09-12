From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Tue, 12 Sep 2023 16:11:32 +0000
Message-ID: <254561.rc1323274401@nixpkgs.nixlore.dev>
In-Reply-To: <254561.patch.b79cb79b168d@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev> <254561.patch.b79cb79b168d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#discussion_r1323274401
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence2/default.nix b/pkgs/tools/networking/telepresence2/default.nix
> @@ -1,27 +1,51 @@
> [...]
> +{ lib
> +, pkgs
> +, fetchFromGitHub
> +, buildGoModule
> +}:
>  
> +let
> +  fusehttp = buildGoModule rec {

Minor: should be `fuseftp` instead of `fusehttp`?
