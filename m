From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fs-uae-launcher Qt wrapping issue
Date: Mon, 03 Oct 2022 12:42:07 +0000
Message-ID: <194206.rc985737312@nixpkgs.nixlore.dev>
In-Reply-To: <194206.patch.48f810bd79db@nixpkgs.nixlore.dev>
References: <194206@nixpkgs.nixlore.dev> <194206.patch.48f810bd79db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194206#discussion_r985737312
X-GitHub-Login: IvarWithoutBones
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

I think these formatting changes should be reverted, the style used prior to this PR makes diffs a lot clearer to read. Same goes for the other places were spacing was removed.
