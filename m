From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysklogd: fix building against musl
Date: Wed, 20 Jan 2021 19:17:22 +0000
Message-ID: <109894.rc561212518@nixpkgs.nixlore.dev>
In-Reply-To: <109894.patch.cba38a2f4269@nixpkgs.nixlore.dev>
References: <109894@nixpkgs.nixlore.dev> <109894.patch.cba38a2f4269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109894#discussion_r561212518
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysklogd/fix-includes.patch b/pkgs/os-specific/linux/sysklogd/fix-includes.patch
> @@ -0,0 +1,118 @@
> +diff -u sysklogd-1.5.1.orig/klogd.c sysklogd-1.5.1/klogd.c

please describe that the patch is required for musl build only.
Otherwise, someone could try to build without it (on glibc) and remove it on next update, thinking it is not required anymore.
