From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickup: 3.5.262 -> 3.5.452
Date: Tue, 06 Oct 2026 20:25:07 +0000
Message-ID: <571031.patch.afe9d4477d49@nixpkgs.nixlore.dev>
In-Reply-To: <571031@nixpkgs.nixlore.dev>
References: <571031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571031/commits/afe9d4477d498bcfadbaa9377981dd0bca77c560
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index d234cdba8843..3b61a7376237 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -11,12 +11,12 @@
 }:
 let
   pname = "clickup";
-  version = "3.5.262";
+  version = "3.5.452";
 
   src = fetchurl {
     # Using archive.org because the website doesn't store older versions of the software.
-    url = "https://web.archive.org/web/20260727110257/https://desktop.clickup.com/linux";
-    hash = "sha256-8stmEBpvU75JSMBZCjcObLndq+51bqTYb0PK1Yypudc=";
+    url = "https://web.archive.org/web/20261213165828/https://desktop.clickup.com/linux";
+    hash = "sha256-vhnOCML0z2VdRYHAdlAogeg0qqLuGSOM0cEdqLS+4lk=";
   };
 
   appimage = appimageTools.wrapType2 {
