From: "arulagrawal" <arulagrawal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renameutils: fix package on darwin
Date: Tue, 08 Nov 2022 12:27:43 +0000
Message-ID: <195807.rc1016566564@nixpkgs.nixlore.dev>
In-Reply-To: <195807.rc1016472765@nixpkgs.nixlore.dev>
References: <195807@nixpkgs.nixlore.dev> <195807.rc1016472765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195807#discussion_r1016566564
X-GitHub-Login: arulagrawal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/renameutils/install-exec.patch b/pkgs/tools/misc/renameutils/install-exec.patch
> @@ -3,7 +3,7 @@ diff -Naur renameutils-0.12.0-orig/src/Makefile.am renameutils-0.12.0/src/Makefi
>  +++ renameutils-0.12.0/src/Makefile.am	2013-03-25 11:13:21.605447377 +0000
>  @@ -49,7 +49,7 @@
>   	@[ -f icp ] || (echo $(LN_S) icmd icp ; $(LN_S) icmd icp)
> - 
> +
>   install-exec-local:

Yep, my bad, looks like my editor had its own opinions about whitespace. I will remove this file from the PR.
