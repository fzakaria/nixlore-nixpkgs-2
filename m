From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] akregator: build with user feedback support
Date: Sun, 07 Aug 2022 10:13:50 +0000
Message-ID: <185529.patch.b8b8cfeab4c5@nixpkgs.nixlore.dev>
In-Reply-To: <185529@nixpkgs.nixlore.dev>
References: <185529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185529/commits/b8b8cfeab4c5006b0b049e60aee401f3c4645b52
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/akregator.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/akregator.nix b/pkgs/applications/kde/akregator.nix
index 714f636341da..684049d5f0b2 100644
--- a/pkgs/applications/kde/akregator.nix
+++ b/pkgs/applications/kde/akregator.nix
@@ -4,6 +4,7 @@
   qtwebengine,
   grantlee,
   kcmutils, kcrash, kiconthemes, knotifyconfig, kparts, ktexteditor,
+  kuserfeedback,
   kwindowsystem,
   akonadi, akonadi-mime, grantleetheme, kontactinterface, libkdepim, libkleo,
   messagelib, syndication
@@ -23,7 +24,9 @@ mkDerivation {
 
     grantlee
 
-    kcmutils kcrash kiconthemes knotifyconfig kparts ktexteditor kwindowsystem
+    kcmutils kcrash kiconthemes knotifyconfig kparts ktexteditor
+    kuserfeedback
+    kwindowsystem
 
     akonadi akonadi-mime grantleetheme kontactinterface libkdepim libkleo
     messagelib syndication
