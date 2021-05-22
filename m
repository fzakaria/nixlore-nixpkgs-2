From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-retroarch-advanced-launchers: take `lib` arg
Date: Sat, 22 May 2021 14:00:13 +0000
Message-ID: <123624.rc637407544@nixpkgs.nixlore.dev>
In-Reply-To: <123624.patch.76a63de3dc16@nixpkgs.nixlore.dev>
References: <123624@nixpkgs.nixlore.dev> <123624.patch.76a63de3dc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123624#discussion_r637407544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix b/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
> @@ -1,9 +1,7 @@
> -{ stdenv, pkgs, cores, runtimeShell }:
> +{ stdenv, pkgs, lib, cores, runtimeShell }:
>  
>  assert cores != [];
>  
> -with pkgs.lib;

You are sure we do not need ``with lib;`` here anymore?
