From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] konquest: use qtquickcontrols2
Date: Mon, 19 Oct 2020 04:57:22 +0000
Message-ID: <101050.patch.a8e7af22a781@nixpkgs.nixlore.dev>
In-Reply-To: <101050@nixpkgs.nixlore.dev>
References: <101050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101050/commits/a8e7af22a7813a6a48fbde626109b20e8c446d00
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/konquest.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/konquest.nix b/pkgs/applications/kde/konquest.nix
index cfef018de6cc..54a692a0efd4 100644
--- a/pkgs/applications/kde/konquest.nix
+++ b/pkgs/applications/kde/konquest.nix
@@ -4,13 +4,13 @@
 , kdoctools
 , kdelibs4support
 , libkdegames
-, qtquickcontrols
+, qtquickcontrols2
 }:
 
 mkDerivation {
   name = "konquest";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
-  buildInputs = [ kdelibs4support libkdegames qtquickcontrols ];
+  buildInputs = [ kdelibs4support libkdegames qtquickcontrols2 ];
   meta = {
     license = with lib.licenses; [ gpl2 ];
     maintainers = with lib.maintainers; [ lheckemann ];
