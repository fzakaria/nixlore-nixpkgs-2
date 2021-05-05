From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfortran11, gnat11: init at 11.1.0
Date: Wed, 05 May 2021 08:20:26 +0000
Message-ID: <121759.rc626365244@nixpkgs.nixlore.dev>
In-Reply-To: <121759.rc626231534@nixpkgs.nixlore.dev>
References: <121759@nixpkgs.nixlore.dev> <121759.rc626231534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121759#discussion_r626365244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/gnat-cflags-11.patch b/pkgs/development/compilers/gcc/gnat-cflags-11.patch
> @@ -0,0 +1,35 @@
> [...]
> +diff --git a/libada/Makefile.in b/libada/Makefile.in
> +index 522b9207326..ca866c74471 100644
> +--- a/libada/Makefile.in
> ++++ b/libada/Makefile.in
> +@@ -59,7 +59,7 @@ LDFLAGS=
> + CFLAGS=-g
> + PICFLAG = @PICFLAG@
> + GNATLIBFLAGS= -W -Wall -gnatpg -nostdinc

It's possible to remove the context above, so that the patch would apply in both cases.  I think in this case it seems quite safe wrt. possibilities of mis-applying.  But your approach seems perfectly fine to me, too.
