From: "pseud0n" <palermo-phillips@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Added pseud0n maintainer
Date: Thu, 02 Feb 2023 11:58:58 +0000
Message-ID: <214165.patch.14cf74eef634@nixpkgs.nixlore.dev>
In-Reply-To: <214165@nixpkgs.nixlore.dev>
References: <214165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214165/commits/14cf74eef63487d52e17201c9be734a15a23b856
X-GitHub-Login: pseud0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bootloadhid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/bootloadhid/default.nix b/pkgs/tools/misc/bootloadhid/default.nix
index 8f17291ed6b9..cd0feb18ee47 100644
--- a/pkgs/tools/misc/bootloadhid/default.nix
+++ b/pkgs/tools/misc/bootloadhid/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A software-only implementation of a low-speed USB device for Atmel’s AVR® microcontrollers";
     license = lib.licenses.gpl2;
-    maintainers = [  ];
+    maintainers = [ lib.maintainers.pseud0n ];
   };
 }
