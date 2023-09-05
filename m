From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: 2.6.1 -> 2.6.2
Date: Tue, 05 Sep 2023 21:35:06 +0000
Message-ID: <250173.rc1316434358@nixpkgs.nixlore.dev>
In-Reply-To: <250173.patch.e7f7c7ba79ef@nixpkgs.nixlore.dev>
References: <250173@nixpkgs.nixlore.dev> <250173.patch.e7f7c7ba79ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250173#discussion_r1316434358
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

is this patch still needed? i don't see a difference in this line

https://github.com/legionus/kbd/compare/v2.6.1...v2.6.2#diff-c630bb579468ae349fabd8cd7733165012c1db7bf870061ba55095faeed1bf97R29
