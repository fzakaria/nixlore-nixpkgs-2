From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 09:25:50 +0000
Message-ID: <125180.rc642936259@nixpkgs.nixlore.dev>
In-Reply-To: <125180.rc642916956@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.rc642916956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r642936259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch b/pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch
> @@ -0,0 +1,43 @@
> [...]
> +index c0e90b90d..8d5d490ad 100644
> +--- a/data/pkgconfig/libgnome-panel.pc.in
> ++++ b/data/pkgconfig/libgnome-panel.pc.in
> +@@ -4,7 +4,6 @@ libdir=@libdir@
> + includedir=@includedir@
> + datarootdir=@datarootdir@
> + layoutsdir=@datadir@/gnome-panel/layouts
> +-modulesdir=@libdir@/gnome-panel/modules

Ideally, packages would install to their own prefix as described in https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/.
