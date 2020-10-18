From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] konquest: use qtquickcontrols2
Date: Sun, 18 Oct 2020 19:51:20 +0000
Message-ID: <101027.patch.a2937f322b9f@nixpkgs.nixlore.dev>
In-Reply-To: <101027@nixpkgs.nixlore.dev>
References: <101027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101027/commits/a2937f322b9fadae149cf44b2641afe706e209df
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
