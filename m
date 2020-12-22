From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 19:21:56 +0000
Message-ID: <107348.rc547461868@nixpkgs.nixlore.dev>
In-Reply-To: <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547461868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/darwin.patch b/pkgs/tools/package-management/libdnf/darwin.patch
> @@ -0,0 +1,35 @@
> [...]
> ++++ src/libdnf/hy-util.cpp	2020-12-21 14:23:21.000000000 -0800
> +@@ -24,7 +24,20 @@
> + #include <ctype.h>
> + #include <sys/utsname.h>
> + #include <sys/stat.h>
> +-#include <sys/auxv.h>
> ++
> ++// Darwin compatibility hacks

Is this a patch which you grabbed from some PR or upstream? If so please use fetchpatch.
