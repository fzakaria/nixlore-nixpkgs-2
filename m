From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fs-uae-launcher Qt wrapping issue
Date: Wed, 05 Oct 2022 01:19:23 +0000
Message-ID: <194206.rc987450400@nixpkgs.nixlore.dev>
In-Reply-To: <194206.rc985737312@nixpkgs.nixlore.dev>
References: <194206@nixpkgs.nixlore.dev> <194206.rc985737312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194206#discussion_r987450400
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/fs-uae/launcher.nix b/pkgs/applications/emulators/fs-uae/launcher.nix
> @@ -1,9 +1,4 @@
> -{ lib
> -, stdenv
> -, fetchurl
> -, gettext
> -, makeWrapper
> -, python3
> +{ lib, stdenv, fetchurl, gettext, python3, wrapQtAppsHook, wrapGAppsHook, fsuae

There are many discussions about nixfmt itself running around.

Especially, I use one attribute per line because it makes it clear what was changed in the diffs.
I don't need to read a long long line to look that you removed makeWrapper and is now using qt wrappers.
