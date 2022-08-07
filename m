From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] kate: build with user feedback support
Date: Sun, 07 Aug 2022 10:13:48 +0000
Message-ID: <185529.patch.19582cb3329d@nixpkgs.nixlore.dev>
In-Reply-To: <185529@nixpkgs.nixlore.dev>
References: <185529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185529/commits/19582cb3329d9f461ade07214396456fdb3ed3df
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kate.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/kate.nix b/pkgs/applications/kde/kate.nix
index c2ce303e3b5f..de76a476df06 100644
--- a/pkgs/applications/kde/kate.nix
+++ b/pkgs/applications/kde/kate.nix
@@ -4,6 +4,7 @@
   kactivities, kconfig, kcrash, kdbusaddons, kguiaddons, kiconthemes, ki18n,
   kinit, kio, kitemmodels, kjobwidgets, knewstuff, knotifications, konsole,
   kparts, ktexteditor, kwindowsystem, kwallet, kxmlgui, libgit2,
+  kuserfeedback,
   plasma-framework, qtscript, threadweaver
 }:
 
@@ -33,6 +34,7 @@ mkDerivation {
     qtscript kconfig kcrash kguiaddons kiconthemes kinit kjobwidgets kparts
     kxmlgui kdbusaddons kwallet kitemmodels knotifications threadweaver
     knewstuff
+    kuserfeedback
   ];
   propagatedUserEnvPkgs = [ konsole ];
 }
