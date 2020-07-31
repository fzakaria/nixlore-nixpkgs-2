From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 16:34:43 +0000
Message-ID: <94268.rc463712718@nixpkgs.nixlore.dev>
In-Reply-To: <94268.patch.8cb4bd7186a3@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.patch.8cb4bd7186a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r463712718
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cramfsprogs/include-sysmacros.patch b/pkgs/os-specific/linux/cramfsprogs/include-sysmacros.patch
> @@ -0,0 +1,12 @@
> [...]
> +index a2ef018959d..bec83c112d1 100644
> +--- a/mkcramfs.c
> ++++ b/mkcramfs.c
> +@@ -22,6 +22,7 @@
> +  * If you change the disk format of cramfs, please update fs/cramfs/README.
> +  */
> +
> ++#include <sys/sysmacros.h>

should this be upstreamed? doesn't seem NixOS specific
