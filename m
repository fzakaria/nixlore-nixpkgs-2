From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 07 Feb 2021 18:16:14 +0000
Message-ID: <112147.rc571660317@nixpkgs.nixlore.dev>
In-Reply-To: <112147.patch.048ccae8c5ef@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.patch.048ccae8c5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r571660317
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch b/pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch
> @@ -0,0 +1,33 @@
> +From f7e802959d7a5c217ed574cab30404fc769f174d Mon Sep 17 00:00:00 2001
> +From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
> +Date: Sat, 6 Feb 2021 14:26:26 +0100
> +Subject: [PATCH] use sane install dir

this patch checks out with me, feel free to PR. Motivation is that the correct usage of meson is to install into directories using their built-in options https://mesonbuild.com/Builtin-options.html#page-description. Or maybe there's an issue with debian having those per platform `/usr/` directories, can't remember.
