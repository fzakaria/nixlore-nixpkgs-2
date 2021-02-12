From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon,nixos/mastodon: init at 3.3.0
Date: Fri, 12 Feb 2021 14:46:14 +0000
Message-ID: <112898.rc575275557@nixpkgs.nixlore.dev>
In-Reply-To: <112898.rc575230903@nixpkgs.nixlore.dev>
References: <112898@nixpkgs.nixlore.dev> <112898.rc575230903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112898#discussion_r575275557
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
> @@ -0,0 +1,21 @@
> +{ pkgs, stdenv, lib, makeWrapper, yarn2nix, bundix, coreutils,
> +  diffutils, nix-prefetch-github, gnused, jq }:
> +stdenv.mkDerivation rec {
> +  name = "mastodon-update-script";

😂
