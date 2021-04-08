From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy: allow overriding in mopidyPackages scope
Date: Thu, 08 Apr 2021 12:45:03 +0000
Message-ID: <118478.rc609658372@nixpkgs.nixlore.dev>
In-Reply-To: <118478.patch.56a9a8c659db@nixpkgs.nixlore.dev>
References: <118478@nixpkgs.nixlore.dev> <118478.patch.56a9a8c659db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118478#discussion_r609658372
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
> @@ -1,46 +1,39 @@
> -{ newScope, python }:
> +{ lib, pkgs, python }:

Why change this function signature? It looks like `newScope` is the only thing picked from `pkgs`.
