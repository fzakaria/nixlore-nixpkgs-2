From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] kmail: enable user feedback support
Date: Sun, 07 Aug 2022 10:13:56 +0000
Message-ID: <185529.patch.f3f0a132fb82@nixpkgs.nixlore.dev>
In-Reply-To: <185529@nixpkgs.nixlore.dev>
References: <185529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185529/commits/f3f0a132fb82d2daa2a0133e8e679f689f92693e
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kmail.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
index 6a71529eb0f1..29a60880f127 100644
--- a/pkgs/applications/kde/kmail.nix
+++ b/pkgs/applications/kde/kmail.nix
@@ -33,6 +33,7 @@
 , kservice
 , ktextwidgets
 , ktnef
+, kuserfeedback
 , kwallet
 , kwidgetsaddons
 , kwindowsystem
@@ -85,6 +86,7 @@ mkDerivation {
     kservice
     ktextwidgets
     ktnef
+    kuserfeedback
     kwidgetsaddons
     kwindowsystem
     kxmlgui
