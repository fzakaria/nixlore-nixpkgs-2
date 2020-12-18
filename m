From: "andys8" <andys8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tty-share: init at 2.0.0
Date: Fri, 18 Dec 2020 20:10:56 +0000
Message-ID: <98558.rc546067582@nixpkgs.nixlore.dev>
In-Reply-To: <98558.rc545725322@nixpkgs.nixlore.dev>
References: <98558@nixpkgs.nixlore.dev> <98558.rc545725322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98558#discussion_r546067582
X-GitHub-Login: andys8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tty-share/default.nix b/pkgs/applications/misc/tty-share/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoPackage, fetchgit }:
> +
> +buildGoPackage rec {
> +  name = "tty-share";
> +  version = "0.6.2";
> +
> +  src = fetchgit {

Done
