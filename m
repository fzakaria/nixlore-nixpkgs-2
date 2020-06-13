From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode, vscodium: add update.sh script
Date: Sat, 13 Jun 2020 06:56:17 +0000
Message-ID: <90224.rc439715969@nixpkgs.nixlore.dev>
In-Reply-To: <90224.patch.05e16d2886e9@nixpkgs.nixlore.dev>
References: <90224@nixpkgs.nixlore.dev> <90224.patch.05e16d2886e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90224#discussion_r439715969
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update.sh b/pkgs/applications/editors/vscode/update.sh
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env bash
> +
> +command -v grep >/dev/null 2>&1 || { echo >&2 "[grep] is required, but not installed.  Aborting."; exit 1; }

> https://github.com/NixOS/nixpkgs/pull/90125#discussion_r439706215
>
> Deps can be included by using `nix-shell`.
> 
> Example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/minecraft/update.sh
