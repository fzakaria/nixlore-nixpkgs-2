From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libsForQt5.qtwayland: use qtquickcontrols2
Date: Sun, 18 Oct 2020 19:51:19 +0000
Message-ID: <101027.patch.ea962065eef6@nixpkgs.nixlore.dev>
In-Reply-To: <101027@nixpkgs.nixlore.dev>
References: <101027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101027/commits/ea962065eef6e46242483d9c73c4be3d5629bb43
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwayland.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index 01a52810e0f7..44ba4eebdf6e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -1,8 +1,8 @@
-{ qtModule, qtbase, wayland, pkgconfig }:
+{ qtModule, qtbase, qtquickcontrols2, wayland, pkgconfig }:
 
 qtModule {
   name = "qtwayland";
-  qtInputs = [ qtbase ];
+  qtInputs = [ qtbase qtquickcontrols2 ];
   buildInputs = [ wayland ];
   nativeBuildInputs = [ pkgconfig ];
   outputs = [ "out" "dev" "bin" ];
