From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Wed, 06 Jul 2022 15:58:15 +0000
Message-ID: <176139.rc915010711@nixpkgs.nixlore.dev>
In-Reply-To: <176139.rc901803908@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev> <176139.rc901803908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#discussion_r915010711
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpulimit/get-missing-basename.patch b/pkgs/tools/misc/cpulimit/get-missing-basename.patch
> @@ -0,0 +1,21 @@
> [...]
> +--- a/src/process_group.c
> ++++ b/src/process_group.c
> +@@ -2,7 +2,7 @@
> +  *
> +  * cpulimit - a CPU limiter for Linux
> +  *
> +- * Copyright (C) 2005-2012, by:  Angelo Marletta <angelo dot marletta at gmail dot com>
> ++ * Copyright (C) 2005-2012, by:  Angelo Marletta <angelo dot marletta at gmail dot com>

Actually, wait. It's odd there is a diff at all. This file is added in only one commit and not changed in any others.

(I think this is a github patch rendering "quirk")
