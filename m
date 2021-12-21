From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Tue, 21 Dec 2021 09:23:51 +0000
Message-ID: <147411.rc772965078@nixpkgs.nixlore.dev>
In-Reply-To: <147411.rc772431555@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev> <147411.rc772431555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#discussion_r772965078
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/fix-tokenizer-php81.patch b/pkgs/development/interpreters/php/fix-tokenizer-php81.patch
> @@ -0,0 +1,11 @@
> +diff --git a/ext/tokenizer/Makefile.frag b/ext/tokenizer/Makefile.frag
> +index 745cbfce91..7970027607 100644
> +--- a/ext/tokenizer/Makefile.frag
> ++++ b/ext/tokenizer/Makefile.frag
> +@@ -1,5 +1,4 @@
> +-$(top_srcdir)/ext/tokenizer/tokenizer_data.c: $(top_srcdir)/Zend/zend_language_parser.y

Could you please review once again? Patch from @stephank has been updated.
