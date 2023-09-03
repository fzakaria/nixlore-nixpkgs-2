From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Sun, 03 Sep 2023 16:24:55 +0000
Message-ID: <253113.rc1314285021@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314266390@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314266390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314285021
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,65 @@
> +{ lib, fetchurl, stdenv, wrapGAppsHook, dpkg, autoPatchelfHook,
> +  glibc, gcc-unwrapped, nss, libdrm, mesa, alsa-lib, xdg-utils, systemd }:
> +let

That doubles the length of a lot of my substitutions in the install phase, I feel it just makes it read a lot less cleanly.
