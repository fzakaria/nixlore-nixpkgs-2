From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 13:03:11 +0000
Message-ID: <145157.rc745595063@nixpkgs.nixlore.dev>
In-Reply-To: <145157.rc745592642@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.rc745592642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745595063
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcds/Makefile.patch b/pkgs/development/libraries/libcds/Makefile.patch
> @@ -0,0 +1,9 @@
> +diff --git a/Makefile b/Makefile.b
> +index 872af46..da6ac6f 100644
> +--- a/Makefile
> ++++ b/Makefile.b
> +@@ -165,4 +165,3 @@ test:
> + 	valgrind ./$(NAME).tests --track-origins=yes --leak-check=full
> + 	mkdir html || rm -rf html/*
> + 	gcovr -r . --exclude=bench --html --html-details -o html/coverage.html

we probably don't need valgrind either
