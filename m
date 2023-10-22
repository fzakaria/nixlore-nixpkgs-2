From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 22 Oct 2023 23:12:45 +0000
Message-ID: <238331.rc1367987624@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1367857401@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1367857401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1367987624
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,9 +1,60 @@
> -{ lib }:
> -  let inherit (lib.attrsets) mapAttrs; in
> +{ lib
> +}:
> +let
> + inherit (lib.attrsets) mapAttrs;
> +
> + selectEmulator = platform: pkgs:

5dd051aa06a2
