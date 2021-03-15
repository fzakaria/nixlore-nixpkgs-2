From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.8 -> 1.4.9
Date: Mon, 15 Mar 2021 22:48:06 +0000
Message-ID: <115625.rc594734973@nixpkgs.nixlore.dev>
In-Reply-To: <115625.patch.aea3ad0d4d2c@nixpkgs.nixlore.dev>
References: <115625@nixpkgs.nixlore.dev> <115625.patch.aea3ad0d4d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115625#discussion_r594734973
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/playtests-darwin.patch b/pkgs/tools/compression/zstd/playtests-darwin.patch
> @@ -1,18 +1,28 @@
> [...]
> -@@ -109,5 +109,2 @@ esac
> +@@ -112,17 +112,10 @@ case "$OS" in
> + esac
> + 
>   case "$UNAME" in
>  -  Darwin) MD5SUM="md5 -r" ;;
>  -  FreeBSD) MD5SUM="gmd5sum" ;;
> +-  NetBSD) MD5SUM="md5 -n" ;;

What's the connection between these changes (adding netbsd to this patch) and the 1.48 -> 1.49 update? Also, what's the purpose of this patch?
