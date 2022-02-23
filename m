From: "Lunarequest" <Lunarequest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Wed, 23 Feb 2022 13:43:23 +0000
Message-ID: <161140.rc812903518@nixpkgs.nixlore.dev>
In-Reply-To: <161140.rc812900355@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.rc812900355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r812903518
X-GitHub-Login: Lunarequest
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

the default make file has the install hard coded to `/usr/local/bin`, its pretty much just convince to set it to out
