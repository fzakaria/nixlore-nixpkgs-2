From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Fri, 12 Mar 2021 20:42:47 +0000
Message-ID: <116067.rc593438423@nixpkgs.nixlore.dev>
In-Reply-To: <116067@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r593438423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/allow-prefix-override.patch b/pkgs/tools/misc/empty/allow-prefix-override.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -13,7 +13,7 @@
> + CC =	cc
> + LIBS =	-lutil
> + 
> +-PREFIX = /usr/local
> ++PREFIX ?= /usr/local

Please convert this patch to subsituteInPlace.
