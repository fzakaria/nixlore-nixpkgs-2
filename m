From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] dolphin: build with user feedback support
Date: Sun, 07 Aug 2022 10:13:47 +0000
Message-ID: <185529.patch.fc6ff6930257@nixpkgs.nixlore.dev>
In-Reply-To: <185529@nixpkgs.nixlore.dev>
References: <185529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185529/commits/fc6ff6930257a261081436f47607c52fd34329ef
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/dolphin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/dolphin.nix b/pkgs/applications/kde/dolphin.nix
index 91ab0f8f57b1..b15c6fea4a0e 100644
--- a/pkgs/applications/kde/dolphin.nix
+++ b/pkgs/applications/kde/dolphin.nix
@@ -5,6 +5,7 @@
   kcompletion, kconfig, kcoreaddons, kdbusaddons,
   kfilemetadata, ki18n, kiconthemes, kinit, kio, knewstuff, knotifications,
   kparts, ktexteditor, kwindowsystem, phonon, solid,
+  kuserfeedback,
   wayland, qtwayland
 }:
 
@@ -23,6 +24,7 @@ mkDerivation {
     kcoreaddons kdbusaddons kfilemetadata ki18n kiconthemes
     kinit kio knewstuff knotifications kparts ktexteditor kwindowsystem
     phonon solid
+    kuserfeedback
     wayland qtwayland
   ];
   outputs = [ "out" "dev" ];
