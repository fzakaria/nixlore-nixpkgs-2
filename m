From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] bluedevil: fix evaluation
Date: Tue, 24 Nov 2020 22:05:20 +0000
Message-ID: <104810.patch.6d54c6803109@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810/commits/6d54c68031091ae3c6906514efa5052bcd3737e6
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/bluedevil.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/bluedevil.nix b/pkgs/desktops/plasma-5/bluedevil.nix
index e234398429d2..7500dda7e3f2 100644
--- a/pkgs/desktops/plasma-5/bluedevil.nix
+++ b/pkgs/desktops/plasma-5/bluedevil.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation, extra-cmake-modules, shared-mime-info,
+  mkDerivation, lib, extra-cmake-modules, shared-mime-info,
   qtbase, qtdeclarative, bluez-qt,
   kcoreaddons, kdbusaddons, kded, ki18n, kiconthemes, kio, knotifications,
   kwidgetsaddons, kwindowsystem, plasma-framework
