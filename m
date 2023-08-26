From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] remnote: Add icon
Date: Sat, 26 Aug 2023 08:14:42 +0000
Message-ID: <251546.patch.9ca638c9c20c@nixpkgs.nixlore.dev>
In-Reply-To: <251546@nixpkgs.nixlore.dev>
References: <251546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251546/commits/9ca638c9c20c0351eceeecd951b88e1a296f71a0
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index 2abd38beabc5e..d5101cbb50a06 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -3,11 +3,14 @@
 appimageTools.wrapType2 rec {
   pname = "remnote";
   version = "1.12.18";
-
   src = fetchurl {
     url = "https://download.remnote.io/remnote-desktop/RemNote-${version}.AppImage";
     sha256 = "sha256-z/LTsX65rN+AJbpCTzIabpgUadFe6SnRRDKOkexZyjQ=";
   };
+  icon = fetchurl {
+    url = "https://www.remnote.io/icon.png";
+    sha256 = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
+  };
 
   meta = with lib; {
     description = "A note-taking application focused on learning and productivity";
