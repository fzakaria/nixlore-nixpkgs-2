From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode, vscodium: add update.sh script
Date: Sat, 13 Jun 2020 06:57:18 +0000
Message-ID: <90224.rc439716014@nixpkgs.nixlore.dev>
In-Reply-To: <90224.rc439715969@nixpkgs.nixlore.dev>
References: <90224@nixpkgs.nixlore.dev> <90224.rc439715969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90224#discussion_r439716014
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update.sh b/pkgs/applications/editors/vscode/update.sh
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env bash
> +
> +command -v grep >/dev/null 2>&1 || { echo >&2 "[grep] is required, but not installed.  Aborting."; exit 1; }

Fixed
