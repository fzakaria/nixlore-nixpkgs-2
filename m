From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode, vscodium: 1.45.1 -> 1.46.0
Date: Sat, 13 Jun 2020 03:54:53 +0000
Message-ID: <90125.rc439706215@nixpkgs.nixlore.dev>
In-Reply-To: <90125.r430111097@nixpkgs.nixlore.dev>
References: <90125@nixpkgs.nixlore.dev> <90125.r430111097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90125#discussion_r439706215
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update.sh b/pkgs/applications/editors/vscode/update.sh
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env bash
> +
> +command -v grep >/dev/null 2>&1 || { echo >&2 "[grep] is required, but not installed.  Aborting."; exit 1; }

Deps can be included by using `nix-shell`. 

Example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/minecraft/update.sh
