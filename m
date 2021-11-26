From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Fri, 26 Nov 2021 02:22:04 +0000
Message-ID: <146234.rc757191590@nixpkgs.nixlore.dev>
In-Reply-To: <146234.rc757183720@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.rc757183720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r757191590
X-GitHub-Login: bendlas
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

I'd hope so. This was the reason I created a patch for it, instead of using `postPatch`. see https://github.com/forthy42/gforth/pull/36
