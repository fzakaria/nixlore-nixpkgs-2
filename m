From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] cairo: Fix `cairo-pdf` in `meta.pkgConfigModules`
Date: Sat, 11 Feb 2023 16:05:23 +0000
Message-ID: <215844.patch.e7d06f4b0c6f@nixpkgs.nixlore.dev>
In-Reply-To: <215844@nixpkgs.nixlore.dev>
References: <215844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215844/commits/e7d06f4b0c6fa035b4b4a1f12aabe410d9d8f58e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cairo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index ee8e436d2926..70a59bfa0db7 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -156,7 +156,7 @@ in {
       "cairo-ps"
       "cairo-svg"
     ] ++ lib.optional gobjectSupport "cairo-gobject"
-      ++ lib.optional pdfSupport "cairo-gobject";
+      ++ lib.optional pdfSupport "cairo-pdf";
     platforms = platforms.all;
   };
 })
