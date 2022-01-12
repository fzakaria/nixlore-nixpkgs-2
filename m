From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.sponsorblock: unstable-2020-07-05 -> unstable-2021-12-23
Date: Wed, 12 Jan 2022 14:37:06 +0000
Message-ID: <154563.rc783133410@nixpkgs.nixlore.dev>
In-Reply-To: <154563.rc782658523@nixpkgs.nixlore.dev>
References: <154563@nixpkgs.nixlore.dev> <154563.rc782658523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154563#discussion_r783133410
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/update-sponsorblock.sh b/pkgs/applications/video/mpv/scripts/update-sponsorblock.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p git gnused jq nix-prefetch-git
> +mpv_sponsorblock_git='/var/tmp/mpv_sponsorblock.git'

Why wouldn't it? When running the following commands prior to the update script it works as expected.

```sh
rm -rf '/var/tmp/mpv_sponsorblock.git'
git init '/var/tmp/mpv_sponsorblock.git'
git -C '/var/tmp/mpv_sponsorblock.git' remote add origin 'https://github.com/po5/mpv_sponsorblock.git'
```
