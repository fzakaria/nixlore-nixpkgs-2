From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clutter: remove outdated meta.longDescription
Date: Tue, 19 Oct 2021 14:05:58 +0000
Message-ID: <142214.patch.1fdb4371091e@nixpkgs.nixlore.dev>
In-Reply-To: <142214@nixpkgs.nixlore.dev>
References: <142214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142214/commits/1fdb4371091e89892df5019f1fbe7ac81f8c223d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/clutter/default.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/development/libraries/clutter/default.nix b/pkgs/development/libraries/clutter/default.nix
index 56a28b80e246..f365723a9e70 100644
--- a/pkgs/development/libraries/clutter/default.nix
+++ b/pkgs/development/libraries/clutter/default.nix
@@ -76,22 +76,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Library for creating fast, dynamic graphical user interfaces";
-
-    longDescription = ''
-      Clutter is free software library for creating fast, compelling,
-       portable, and dynamic graphical user interfaces.  It is a core part
-       of MeeGo, and is supported by the open source community.  Its
-       development is sponsored by Intel.
-
-       Clutter uses OpenGL for rendering (and optionally OpenGL|ES for use
-       on mobile and embedded platforms), but wraps an easy to use,
-       efficient, flexible API around GL's complexity.
-
-       Clutter enforces no particular user interface style, but provides a
-       rich, generic foundation for higher-level toolkits tailored to
-       specific needs.
-    '';
-
     license = lib.licenses.lgpl2Plus;
     homepage = "http://www.clutter-project.org/";
     maintainers = with lib.maintainers; [ doronbehar ];
