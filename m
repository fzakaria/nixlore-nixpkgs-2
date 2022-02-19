From: "Arya K" <aryakiran@zohomail.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fix minor issues with default.nix
Date: Sat, 19 Feb 2022 08:11:44 +0000
Message-ID: <160857.patch.6d4aab34c2ff@nixpkgs.nixlore.dev>
In-Reply-To: <160857@nixpkgs.nixlore.dev>
References: <160857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160857/commits/6d4aab34c2ff95db52da71443fc794f6b41bb237
X-GitHub-Login: gi-yt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/blesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/blesh/default.nix b/pkgs/misc/blesh/default.nix
index 10533acf4bfc..12f7fdb3136b 100644
--- a/pkgs/misc/blesh/default.nix
+++ b/pkgs/misc/blesh/default.nix
@@ -3,7 +3,7 @@ stdenv.mkDerivation rec {
   pname = "blesh";
   version = "0.3.3"; 
 
-  src = pkgs.fetchgit {
+  src = fetchgit {
     url = "https://github.com/akinomyoga/ble.sh.git";
     rev = "398e404d624ef6365d9175882e24f6e180d8b6b2";
     sha256 = "09i6a45lcd8gb0397hcffwsc5fqam8f7wk2yw9qgjjrb7i9n1235";
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
  meta = with lib; {
     homepage = "https://github.com/akinomyoga/ble.sh";
     description = "A full-featured line editor written in pure Bash";
-    longDescription = "A full-featured line editor written in pure Bash with Syntax highlighting, auto suggestions, vim modes, etc. in Bash interactive sessions! ";
+    longDescription = "A full-featured line editor written in pure Bash with Syntax highlighting, auto suggestions, vim modes, etc. in Bash interactive sessions!";
     license = licenses.bsd3;
     maintainers = with maintainers; [ aryak ];
     platforms = platforms.linux;
