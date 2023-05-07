From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] [wip] create base category `software`
Date: Sun, 07 May 2023 03:40:12 +0000
Message-ID: <230439.patch.cbd5790b590c@nixpkgs.nixlore.dev>
In-Reply-To: <230439@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439/commits/cbd5790b590cba72863c317f235e968c4aa822f1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/categories-set.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/categories-set.nix b/maintainers/categories-set.nix
index b21edc36fa39..7ae015f60886 100644
--- a/maintainers/categories-set.nix
+++ b/maintainers/categories-set.nix
@@ -46,6 +46,18 @@ let
 
   # "Custom" list of categories for the use of Nixpkgs
   nixpkgsAdditionalCategories = {
+    software = {
+      name = "Software";
+      description = ''
+        Any piece of software, here understood as a set of data, routines and
+        programs associated with the operation of a computer system.
+
+        This category is a catch-all placeholder for situations in which a more
+        specific category is not possible or desired - such as automatically
+        generated packages.
+      '';
+      relatedCategories = [ /* Always empty*/ ];
+    };
   };
 
   allCategories = lib.foldl lib.recursiveUpdate {} [
