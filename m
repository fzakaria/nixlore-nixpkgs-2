From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/8]_imapsync:_correct_license_(gpl2Plus_=E2=86=92_nlpl)?=
Date: Sun, 27 Jun 2021 21:29:16 +0000
Message-ID: <128462.patch.6bd5525910cb@nixpkgs.nixlore.dev>
In-Reply-To: <128462@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462/commits/6bd5525910cb4230bf1f7bc2ec5cf2243a32e88a
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/imapsync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
index 2cca09619920..a4ae61e6cabb 100644
--- a/pkgs/tools/networking/imapsync/default.nix
+++ b/pkgs/tools/networking/imapsync/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://imapsync.lamiral.info/";
     description = "Mail folder synchronizer between IMAP servers";
-    license = licenses.gpl2Plus;
+    license = licenses.nlpl;
     platforms = platforms.linux;
     maintainers = with maintainers; [ pSub ];
   };
