From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20200201_a -> 20200601_b
Date: Fri, 19 Jun 2020 10:18:49 +0000
Message-ID: <91096.rc442757464@nixpkgs.nixlore.dev>
In-Reply-To: <91096.patch.2aa61ce9d68f@nixpkgs.nixlore.dev>
References: <91096@nixpkgs.nixlore.dev> <91096.patch.2aa61ce9d68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91096#discussion_r442757464
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/wrapper.patch b/pkgs/applications/science/astronomy/gildas/wrapper.patch
> @@ -1,12 +1,13 @@
> [...]
> -@@ -0,0 +1,15 @@
> +@@ -0,0 +1,16 @@
>  +#!/bin/sh -e
>  +
>  +export GAG_ROOT_DIR="%%OUT%%"
>  +export GAG_PATH="${GAG_ROOT_DIR}/etc"
>  +export GAG_EXEC_SYSTEM="libexec"
> ++export GAG_GAG="${HOME}/.gag"

Thanks to @bardeau for the tip.
