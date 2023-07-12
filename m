From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Wed, 12 Jul 2023 19:27:26 +0000
Message-ID: <242681.rc1261638660@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1261589050@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1261589050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261638660
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/gi-crystal/gi-crystal.patch b/pkgs/applications/misc/collision/gi-crystal/gi-crystal.patch
> @@ -0,0 +1,11 @@
> +--- a/Makefile	2023-07-08 09:55:34.286726723 +0300
> ++++ b/Makefile	2023-07-08 09:56:06.302214795 +0300
> +@@ -1,7 +1,7 @@
> + .PHONY: test just-test oldlibs-test generator test-binding libtest compare recompare doc
> + 
> + test: test-binding
> +-	./bin/spec $(RSPEC_OPTS)
> ++	sh bin/spec $(RSPEC_OPTS)

This patch was removed in https://github.com/NixOS/nixpkgs/commit/9c1cd513a09b5380ac72043e690390c54590a6bb
