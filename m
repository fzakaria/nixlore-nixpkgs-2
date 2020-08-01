From: "Alexander C. Bodoh" <alexander.c.bodoh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update maintainer information for 'Alexander C. Bodoh'
Date: Sat, 01 Aug 2020 17:23:50 +0000
Message-ID: <94461.patch.bf7882ea25b5@nixpkgs.nixlore.dev>
In-Reply-To: <94461@nixpkgs.nixlore.dev>
References: <94461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94461/commits/bf7882ea25b5a27dc52da5339c82c0214fe44f23
X-GitHub-Login: alexander-c-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                         | 8 ++++----
 pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix | 2 +-
 pkgs/misc/cups/drivers/mfcj835dwlpr/default.nix         | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 31fa4292ebf7..26854987a1eb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9031,11 +9031,11 @@
     githubId = 1319905;
     name = "Uma Zalakain";
   };
-  zandroidius = {
-    email = "abodoh.github@gmail.com";
-    github = "zandroidius";
+  alexander-c-b = {
+    email = "alexander.c.bodoh@gmail.com";
+    github = "alexander-c-b";
     githubId = 64812209;
-    name = "Alexander Bodoh";
+    name = "Alexander C. Bodoh";
   };
   zaninime = {
     email = "francesco@zanini.me";
diff --git a/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix
index e8ba84058f06..3e92055fb28e 100644
--- a/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix
+++ b/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation rec {
     license = with licenses; gpl2;
     platforms = with platforms; linux;
     downloadPage = https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj835dw_us&os=128;
-    maintainers = with maintainers; [ zandroidius ];
+    maintainers = with maintainers; [ alexander-c-b ];
   };
 }
diff --git a/pkgs/misc/cups/drivers/mfcj835dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcj835dwlpr/default.nix
index 67a9850279fd..563c1de1d088 100644
--- a/pkgs/misc/cups/drivers/mfcj835dwlpr/default.nix
+++ b/pkgs/misc/cups/drivers/mfcj835dwlpr/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     downloadPage = https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj835dw_us&os=128;
     homepage     = http://www.brother.com/;
     license      = with licenses; unfree;
-    maintainers  = with maintainers; [ zandroidius ];
+    maintainers  = with maintainers; [ alexander-c-b ];
     platforms    = with platforms; linux;
   };
 }
