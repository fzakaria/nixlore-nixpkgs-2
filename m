From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pim-data-exporter: enable user feedback support
Date: Sun, 07 Aug 2022 10:13:55 +0000
Message-ID: <185529.patch.b4c450422e8f@nixpkgs.nixlore.dev>
In-Reply-To: <185529@nixpkgs.nixlore.dev>
References: <185529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185529/commits/b4c450422e8fbe35a2147ea6e9e774233d48969f
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/pim-data-exporter.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/pim-data-exporter.nix b/pkgs/applications/kde/pim-data-exporter.nix
index c1a2270641bd..1bc54cac3e14 100644
--- a/pkgs/applications/kde/pim-data-exporter.nix
+++ b/pkgs/applications/kde/pim-data-exporter.nix
@@ -3,7 +3,9 @@
   extra-cmake-modules, kdoctools,
   akonadi, akonadi-notes, kcalendarcore, kcmutils, kcrash, kdbusaddons,
   kidentitymanagement, kldap, kmailtransport, knewstuff, knotifications,
-  knotifyconfig, kparts, kross, ktexteditor, kwallet, libkdepim, libkleo,
+  knotifyconfig, kparts, kross, ktexteditor,
+  kuserfeedback,
+  kwallet, libkdepim, libkleo,
   pimcommon, qttools, karchive, mailcommon, messagelib
 }:
 
@@ -19,7 +21,9 @@ mkDerivation {
   buildInputs = [
     akonadi akonadi-notes kcalendarcore kcmutils kcrash kdbusaddons
     kidentitymanagement kldap kmailtransport knewstuff knotifications
-    knotifyconfig kparts kross ktexteditor kwallet libkdepim libkleo pimcommon
+    knotifyconfig kparts kross ktexteditor
+    kuserfeedback
+    kwallet libkdepim libkleo pimcommon
     qttools karchive mailcommon messagelib
   ];
 }
