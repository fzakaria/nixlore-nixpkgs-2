From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: 2.4.0 -> 2.5.0
Date: Tue, 09 Nov 2021 20:54:06 +0000
Message-ID: <144970.rc746029968@nixpkgs.nixlore.dev>
In-Reply-To: <144970.patch.6cc22b4d4a14@nixpkgs.nixlore.dev>
References: <144970@nixpkgs.nixlore.dev> <144970.patch.6cc22b4d4a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144970#discussion_r746029968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terranix/default.nix b/pkgs/applications/networking/cluster/terranix/default.nix
> @@ -1,26 +1,37 @@
> -{ lib, stdenv, fetchFromGitHub, ... }:
> +{ stdenv, lib, fetchFromGitHub, jq, nix, ... }:

I think the ... can be removed.
