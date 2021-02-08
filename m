From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Mon, 08 Feb 2021 11:44:47 +0000
Message-ID: <112147.rc571982630@nixpkgs.nixlore.dev>
In-Reply-To: <112147.rc571660317@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.rc571660317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r571982630
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch b/pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch
> @@ -0,0 +1,33 @@
> +From f7e802959d7a5c217ed574cab30404fc769f174d Mon Sep 17 00:00:00 2001
> +From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
> +Date: Sat, 6 Feb 2021 14:26:26 +0100
> +Subject: [PATCH] use sane install dir

prefix is /usr/local sometimes, so not sure if this is something upstream wants, as they expect it in /usr
