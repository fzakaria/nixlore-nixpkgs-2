From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 17 Mar 2023 17:26:55 +0000
Message-ID: <221692.rc1140511832@nixpkgs.nixlore.dev>
In-Reply-To: <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1140511832
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/0001-Changing-paths-to-be-nix-compatible.patch b/pkgs/applications/graphics/gscreenshot/0001-Changing-paths-to-be-nix-compatible.patch
> @@ -0,0 +1,36 @@
> [...]
> + Categories=Graphics;
> +diff --git a/src/gscreenshot/screenshooter/xdg_desktop_portal.py b/src/gscreenshot/screenshooter/xdg_desktop_portal.py
> +index 78b4b71..914a285 100644
> +--- a/src/gscreenshot/screenshooter/xdg_desktop_portal.py
> ++++ b/src/gscreenshot/screenshooter/xdg_desktop_portal.py
> +@@ -1,4 +1,4 @@
> +-#!/usr/bin/python3
> ++#!/usr/bin/env python3

Isn't this shebang line re-written by `buildPythonApplication` anyway?
