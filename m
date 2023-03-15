From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 15 Mar 2023 10:06:23 +0000
Message-ID: <221229.rc1136811714@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.903f78ebde59@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.903f78ebde59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1136811714
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/no-version-check.patch b/pkgs/games/anki/no-version-check.patch
> @@ -1,13 +0,0 @@
> -diff -Nurp anki-2.0.33.orig/aqt/main.py anki-2.0.33/aqt/main.py
> ---- anki-2.0.33.orig/aqt/main.py	2016-01-05 21:37:53.904533750 +0100
> -+++ anki-2.0.33/aqt/main.py	2016-01-05 21:39:11.469175976 +0100
> -@@ -820,6 +820,9 @@ title="%s">%s</button>''' % (
> -     ##########################################################################
> -
> -     def setupAutoUpdate(self):
> -+        # Don't check for latest version since the versions are

I'll re-add this patch before going out of draft
