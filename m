From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Sun, 15 Aug 2021 18:56:14 +0000
Message-ID: <121406.rc689129258@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.47c0dee3f90c@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.47c0dee3f90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r689129258
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/davical/default.nix b/pkgs/servers/web-apps/davical/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, lib, gettext, fetchFromGitLab }:
> +
> +let
> +  awl = import ./awl.nix { inherit stdenv lib gettext fetchFromGitLab; };

It is better to expose awl in all-packages.nix so that the end user can override it in an overlay.
