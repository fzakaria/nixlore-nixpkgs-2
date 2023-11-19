From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Sun, 19 Nov 2023 19:30:02 +0000
Message-ID: <186462.rc1398480493@nixpkgs.nixlore.dev>
In-Reply-To: <186462.rc1397119504@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.rc1397119504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1398480493
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/kent-utils.patch b/pkgs/applications/science/biology/kent/kent-utils.patch
> @@ -0,0 +1,27 @@
> +--- ./src/utils/bigWigCat/makefile.orig	2023-03-27 14:03:01.585896516 +0000

Regarding your comment above: as I understand it, kent disable patching and enabling it back is needed for this older version. I haven't figured out another way of doing it.
