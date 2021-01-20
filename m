From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysklogd: fix building against musl
Date: Wed, 20 Jan 2021 19:32:15 +0000
Message-ID: <109894.rc561223791@nixpkgs.nixlore.dev>
In-Reply-To: <109894.rc561212518@nixpkgs.nixlore.dev>
References: <109894@nixpkgs.nixlore.dev> <109894.rc561212518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109894#discussion_r561223791
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysklogd/fix-includes.patch b/pkgs/os-specific/linux/sysklogd/fix-includes.patch
> @@ -0,0 +1,118 @@
> +diff -u sysklogd-1.5.1.orig/klogd.c sysklogd-1.5.1/klogd.c

added a comment at the top of the patch file as well as changed its name, PTAL

yeah breaking things for musl seems like it might be unavoidable without some kind of testing, but don't know nix enough yet to have any suggestions (other than tracking some packages in my own hydra)
