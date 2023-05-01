From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fedora-backgrounds: init f35 to f38
Date: Mon, 01 May 2023 04:44:59 +0000
Message-ID: <229225.rc1181387983@nixpkgs.nixlore.dev>
In-Reply-To: <229225@nixpkgs.nixlore.dev>
References: <229225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229225#discussion_r1181387983
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/fedora-backgrounds/f36-fix-xfce-path.patch b/pkgs/data/misc/fedora-backgrounds/f36-fix-xfce-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 7207745..35c823a 100644
> +--- a/default/Makefile
> ++++ b/default/Makefile
> +@@ -1,7 +1,7 @@
> + WP_NAME=f36
> + WP_BIGNAME=F36
> + WP_DIR=$(DESTDIR)/usr/share/backgrounds/$(WP_NAME)
> +-WP_DIR_LN=/usr/share/backgrounds/$(WP_NAME)

Could the patch be converted to `makeFlags` or `installFlags` in pkgs/data/misc/fedora-backgrounds/generic.nix?
