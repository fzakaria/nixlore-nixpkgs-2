From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] korganizer: build with user feedback support
Date: Sun, 07 Aug 2022 10:13:52 +0000
Message-ID: <185529.patch.277320f49efe@nixpkgs.nixlore.dev>
In-Reply-To: <185529@nixpkgs.nixlore.dev>
References: <185529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185529/commits/277320f49efe9402bcb1fa3e371e4f4391104d48
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/korganizer.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/korganizer.nix b/pkgs/applications/kde/korganizer.nix
index 36edffb4eabd..e4c5a8dc5176 100644
--- a/pkgs/applications/kde/korganizer.nix
+++ b/pkgs/applications/kde/korganizer.nix
@@ -7,7 +7,9 @@
   akonadi-calendar, akonadi-contacts, akonadi-notes, akonadi-search,
   calendarsupport, eventviews, incidenceeditor, kcalutils,
   kholidays, kidentitymanagement, kldap, kmailtransport, kontactinterface,
-  kparts, kpimtextedit, pimcommon,
+  kparts, kpimtextedit,
+  kuserfeedback,
+  pimcommon,
 }:
 
 mkDerivation {
@@ -26,6 +28,8 @@ mkDerivation {
     akonadi-calendar akonadi-contacts akonadi-notes akonadi-search
     calendarsupport eventviews incidenceeditor kcalutils
     kholidays kidentitymanagement kldap kmailtransport kontactinterface
-    kparts kpimtextedit pimcommon
+    kparts kpimtextedit
+    kuserfeedback
+    pimcommon
   ];
 }
