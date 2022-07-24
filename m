From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-top: init at unstable-2017-10-16
Date: Sun, 24 Jul 2022 20:02:34 +0000
Message-ID: <180887.rc928305861@nixpkgs.nixlore.dev>
In-Reply-To: <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
References: <180887@nixpkgs.nixlore.dev> <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180887#discussion_r928305861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-top/0001-Patch-plugindir-to-output.patch b/pkgs/applications/misc/rofi-top/0001-Patch-plugindir-to-output.patch
> @@ -0,0 +1,15 @@
> +diff -u a/configure.ac b/configure.ac
> +--- a/configure.ac  2022-07-08 20:18:30.951661098 +0200
> ++++ b/configure.ac  2022-07-08 20:35:46.865713449 +0200
> +@@ -53,8 +53,9 @@
> + dnl ---------------------------------------------------------------------
> + PKG_CHECK_MODULES([glib],     [glib-2.0 >= 2.40 gio-unix-2.0 gmodule-2.0 libgtop-2.0])
> + PKG_CHECK_MODULES([rofi],     [rofi])
> ++PKG_CHECK_MODULES([cairo],    [cairo cairo-xcb])

This line belongs into the cairo patch.
