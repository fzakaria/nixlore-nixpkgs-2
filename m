From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: 2.6.1 -> 2.6.2
Date: Tue, 05 Sep 2023 23:07:06 +0000
Message-ID: <250173.rc1316502395@nixpkgs.nixlore.dev>
In-Reply-To: <250173.rc1316434358@nixpkgs.nixlore.dev>
References: <250173@nixpkgs.nixlore.dev> <250173.rc1316434358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250173#discussion_r1316502395
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/search-paths.patch b/pkgs/os-specific/linux/kbd/search-paths.patch
> @@ -52,10 +52,9 @@ Without this patch, kbd will only look inside
> [...]
>  --- a/src/loadkeys.c
>  +++ b/src/loadkeys.c
> -@@ -27,6 +27,7 @@
> +@@ -27,5 +27,6 @@
>   
>   static const char *const dirpath1[] = {
> - 	"",
>  +	"/etc/kbd/" KEYMAPDIR "/**",

I have mixed this up, sorry. Now it makes sense.
