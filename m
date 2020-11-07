From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Reorganize windowmaker dockapps
Date: Sat, 07 Nov 2020 15:50:26 +0000
Message-ID: <103050.rc519190466@nixpkgs.nixlore.dev>
In-Reply-To: <103050.rc519089164@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev> <103050.rc519089164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050#discussion_r519190466
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/default.nix b/pkgs/applications/window-managers/windowmaker/dockapps/default.nix
> @@ -0,0 +1,21 @@
> +{ config, lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: with self; {
> +
> +  dockapps-sources = pkgs.fetchgit {
> +    url = "https://repo.or.cz/dockapps.git";
> +    rev = "b2b9d872ee61c9b329e4597c301e4417cbd9c3ea";

Not so easily. It is essentially a monorepo of a plethora of dockapps.
