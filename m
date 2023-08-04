From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-managers: add file option for a wallpaper
Date: Fri, 04 Aug 2023 20:22:39 +0000
Message-ID: <242472.rc1284819223@nixpkgs.nixlore.dev>
In-Reply-To: <242472.patch.14754a5f5ca2@nixpkgs.nixlore.dev>
References: <242472@nixpkgs.nixlore.dev> <242472.patch.14754a5f5ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242472#discussion_r1284819223
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -54,6 +54,15 @@ in
>              When set to `false` the wallpaper is duplicated to all screens.
>            '';
>          };
> +
> +        file = mkOption {

`file`?
Use a better name, say `wallpaperPath`...
