From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode, vscodium: 1.45.1 -> 1.46.0
Date: Sat, 13 Jun 2020 06:58:04 +0000
Message-ID: <90125.rc439716059@nixpkgs.nixlore.dev>
In-Reply-To: <90125.rc439706215@nixpkgs.nixlore.dev>
References: <90125@nixpkgs.nixlore.dev> <90125.rc439706215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90125#discussion_r439716059
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update.sh b/pkgs/applications/editors/vscode/update.sh
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env bash
> +
> +command -v grep >/dev/null 2>&1 || { echo >&2 "[grep] is required, but not installed.  Aborting."; exit 1; }

Fixed in #90224
