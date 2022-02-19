From: "Arya K" <aryakiran@zohomail.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fix Formatting
Date: Sat, 19 Feb 2022 08:11:46 +0000
Message-ID: <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
In-Reply-To: <160857@nixpkgs.nixlore.dev>
References: <160857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160857/commits/db2393e482de031c445d9137a2f8236b28e86e6a
X-GitHub-Login: gi-yt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/blesh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/blesh/default.nix b/pkgs/misc/blesh/default.nix
index 12f7fdb3136b..7afd2cf0a3d7 100644
--- a/pkgs/misc/blesh/default.nix
+++ b/pkgs/misc/blesh/default.nix
@@ -9,15 +9,15 @@ stdenv.mkDerivation rec {
     sha256 = "09i6a45lcd8gb0397hcffwsc5fqam8f7wk2yw9qgjjrb7i9n1235";
   };
   configurePhase = ''
- mkdir contrib/.git 
-'';
+    mkdir contrib/.git 
+  '';
   installPhase = ''
     mkdir -p $out/share/doc
     mv out/doc $out/share/doc/blesh
     mv out $out/share/blesh
   '';
 
- meta = with lib; {
+  meta = with lib; {
     homepage = "https://github.com/akinomyoga/ble.sh";
     description = "A full-featured line editor written in pure Bash";
     longDescription = "A full-featured line editor written in pure Bash with Syntax highlighting, auto suggestions, vim modes, etc. in Bash interactive sessions!";
