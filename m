From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cataclysm-dda-git: 2022-08-20 -> 2023-08-09-1243
Date: Wed, 09 Aug 2023 22:52:48 +0000
Message-ID: <248163.rc1289332726@nixpkgs.nixlore.dev>
In-Reply-To: <248163.patch.24535570a3ca@nixpkgs.nixlore.dev>
References: <248163@nixpkgs.nixlore.dev> <248163.patch.24535570a3ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248163#discussion_r1289332726
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
> @@ -24,7 +24,7 @@ let
>  
>      patches = [
>        # Unconditionally look for translation files in $out/share/locale
> -      ./locale-path.patch
> +      ./locale-path-2.patch

This could be named something like `locale-patch-git.patch` to make it clearer.
