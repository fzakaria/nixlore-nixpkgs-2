From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Wed, 23 Feb 2022 15:32:57 +0000
Message-ID: <161140.rc813019783@nixpkgs.nixlore.dev>
In-Reply-To: <161140.rc812900355@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.rc812900355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r813019783
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridecat/fix_install.patch b/pkgs/tools/misc/pridecat/fix_install.patch
> @@ -0,0 +1,24 @@
> +diff --git a/Makefile b/Makefile
> +index 815c27e..d4bc0b3 100644
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -1,4 +1,5 @@
> + CXX ?= clang
> ++out ?= /usr/local

Oh whoops, I misread your patch
