From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.8 -> 1.4.9
Date: Tue, 16 Mar 2021 07:58:33 +0000
Message-ID: <115625.rc594933597@nixpkgs.nixlore.dev>
In-Reply-To: <115625.rc594734973@nixpkgs.nixlore.dev>
References: <115625@nixpkgs.nixlore.dev> <115625.rc594734973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115625#discussion_r594933597
X-GitHub-Login: LeSuisse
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

I confirm I just adapted the existing patch to uptream changes. I will add a comment ;) .
