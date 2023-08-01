From: "hugopl" <hugopl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Tue, 01 Aug 2023 22:19:03 +0000
Message-ID: <244326.rc1281206011@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1278197650@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1278197650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1281206011
X-GitHub-Login: hugopl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/patches/make.patch b/pkgs/applications/misc/rtfm/patches/make.patch
> @@ -0,0 +1,30 @@
> [...]
> ++++ b/Makefile	2023-07-19 12:13:44.627168135 +0300
> +@@ -4,8 +4,7 @@
> + all: configure .WAIT rtfm docsets
> + 
> + configure:
> +-	shards install
> +-	./bin/gi-crystal
> ++	gi-crystal

Looks like you guys are re-doing what shards already does, but at a package level. I mean... if derivations means a packaged code.
