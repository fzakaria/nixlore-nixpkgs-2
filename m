From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Fri, 26 Nov 2021 01:49:05 +0000
Message-ID: <146234.rc757183720@nixpkgs.nixlore.dev>
In-Reply-To: <146234.patch.08836b254e9b@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.patch.08836b254e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r757183720
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/fix-install-txt.patch b/pkgs/development/compilers/gforth/fix-install-txt.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/Makefile.in
> ++++ b/Makefile.in
> +@@ -839,7 +839,7 @@ install-gensources:
> + 		done
> + 		echo "\\ empty site-init" > $(siteforthdir)/siteinit.fs
> +
> +-install-txt:	doc
> ++install-txt:	txt

Is this patch upstreamable?
