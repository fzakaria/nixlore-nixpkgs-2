From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] discover: build with user feedback support
Date: Sun, 07 Aug 2022 10:13:54 +0000
Message-ID: <185529.patch.037cc92ae909@nixpkgs.nixlore.dev>
In-Reply-To: <185529@nixpkgs.nixlore.dev>
References: <185529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185529/commits/037cc92ae90957c3e4ab856093de2b369efc0e7e
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/discover.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
index 82c636bf7a51..a60b78cb9d53 100644
--- a/pkgs/desktops/plasma-5/discover.nix
+++ b/pkgs/desktops/plasma-5/discover.nix
@@ -28,6 +28,7 @@
 , kitemmodels
 , knewstuff
 , kpurpose
+, kuserfeedback
 , kwindowsystem
 , kxmlgui
 , plasma-framework
@@ -61,6 +62,7 @@ mkDerivation {
     kitemmodels
     knewstuff
     kpurpose
+    kuserfeedback
     kwindowsystem
     kxmlgui
     plasma-framework
