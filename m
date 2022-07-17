From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: fix pkgconfig file
Date: Sun, 17 Jul 2022 13:41:56 +0000
Message-ID: <181813.rc922835884@nixpkgs.nixlore.dev>
In-Reply-To: <181813.rc922835094@nixpkgs.nixlore.dev>
References: <181813@nixpkgs.nixlore.dev> <181813.rc922835094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181813#discussion_r922835884
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanomsg/pkgconfig.in.patch b/pkgs/development/libraries/nanomsg/pkgconfig.in.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/pkgconfig.in
> ++++ b/src/pkgconfig.in
> +@@ -1,7 +1,7 @@
> + prefix=@CMAKE_INSTALL_PREFIX@
> + exec_prefix=${prefix}
> + includedir=${prefix}/include
> +-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
> ++libdir=@CMAKE_INSTALL_LIBDIR@

Thanks, I'll file that fix upstream then remove this patch once it's accepted. Want to keep this file in sync with #181821 in the mean time.
