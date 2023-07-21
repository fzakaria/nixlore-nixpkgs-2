From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanout: init at unstable-2023-07-21
Date: Fri, 21 Jul 2023 01:04:48 +0000
Message-ID: <244599.rc1270135494@nixpkgs.nixlore.dev>
In-Reply-To: <244599@nixpkgs.nixlore.dev>
References: <244599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244599#discussion_r1270135494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fanout/use_modules_install.patch b/pkgs/os-specific/linux/fanout/use_modules_install.patch
> @@ -0,0 +1,24 @@
> [...]
> +index 6fd8e28..9da6ebe 100644
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -3,7 +3,7 @@ ifneq ($(KERNELRELEASE),)
> + else
> + 	KERNELDIR ?= /lib/modules/$(shell uname -r)/build
> + 	PWD := $(shell pwd)
> +-

We can delete this hunk, right?
