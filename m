From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/61] talon: fix openssl, name
Date: Mon, 30 Jan 2023 10:02:37 +0000
Message-ID: <213532.patch.cb895accca39@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/cb895accca394f06deca0ff6ffd9f5a692fe946e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/accessibility/talon/default.nix b/pkgs/applications/accessibility/talon/default.nix
index 771822d229c3..6bbf2ed1f7cf 100644
--- a/pkgs/applications/accessibility/talon/default.nix
+++ b/pkgs/applications/accessibility/talon/default.nix
@@ -55,7 +55,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  pname = "talon-bin";
+  pname = "talon";
   inherit version;
 
   # the original url is mutable.
@@ -168,7 +168,7 @@ stdenv.mkDerivation rec {
     qt5.qtbase
     qt5.qtspeech
     qt5.qtx11extras
-    openssl
+    openssl.out # default output is openssl.bin
     libusb
     qt5.qtsvg
     qt5.qtgamepad
