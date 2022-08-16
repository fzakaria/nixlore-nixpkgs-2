From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix pyspnego
Date: Tue, 16 Aug 2022 13:27:06 +0000
Message-ID: <186903.rc946777101@nixpkgs.nixlore.dev>
In-Reply-To: <186903.patch.305e198d796f@nixpkgs.nixlore.dev>
References: <186903@nixpkgs.nixlore.dev> <186903.patch.305e198d796f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903#discussion_r946777101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/k5test/fix-paths.patch b/pkgs/development/python-modules/k5test/fix-paths.patch
> @@ -26,97 +26,100 @@ index e289fac..e2f486a 100644
> [...]
>       def make_ext_test(func):
> +diff --git a/setup.py b/setup.py
> +index e5909f6..0132c9a 100755
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -1,4 +1,4 @@
> +-#!/usr/bin/env python
> ++#!@krb5FullDev@/bin/env python

That should be patched with patchShebangs
