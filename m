From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 14:41:13 +0000
Message-ID: <243569.rc1264448185@nixpkgs.nixlore.dev>
In-Reply-To: <243569.patch.6c330f3fc23b@nixpkgs.nixlore.dev>
References: <243569@nixpkgs.nixlore.dev> <243569.patch.6c330f3fc23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243569#discussion_r1264448185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trelay/Makefile b/pkgs/os-specific/linux/trelay/Makefile
> @@ -0,0 +1,14 @@
> +KERNELRELEASE ?= $(shell uname -r)

We can't use https://github.com/openwrt/openwrt/blob/main/package/kernel/trelay/Makefile ?
