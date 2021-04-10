From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.55.0 -> 1.55.1
Date: Sat, 10 Apr 2021 12:08:08 +0000
Message-ID: <119023.patch.b1716e36d3f9@nixpkgs.nixlore.dev>
In-Reply-To: <119023@nixpkgs.nixlore.dev>
References: <119023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119023/commits/b1716e36d3f98f74a87e98403be632b6756ca939
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index b11a8a8f103a..e7a83f841b08 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0zzdbknmljf1hizmxnrby17i8v3kp98rklinywnr632jwgjms81j";
-    x86_64-darwin = "0mccq1b0l6r1ipxp5gvyam43c2hh8hxdvwqikkz6g7y93p29wz9g";
-    aarch64-linux = "12gpday6gzl1adcykqhgz3xrdm9568a26gsndmplkn2n6l6agnp0";
-    armv7l-linux = "0l886vdw7az0nvvhh14pjawz0yyib59ymychy7gbk8ay5g9vfv03";
+    x86_64-linux = "0zbldmpf3gkkr78fcrn1gy936kdzadjmnymqw7fxk1firxf7bsp6";
+    x86_64-darwin = "0sk9fxvgcj0sy98ibs2v90562chw608lmwx7cz7iw0rzmkymxz3k";
+    aarch64-linux = "1zfgj16m0w80d6a9c5ab1rpflh25wp20dx2l708s0z89ppacszxf";
+    armv7l-linux = "1baga8fn263kplxj9qrjwlqilhnhrj6ia30ykk29wbqlzy90a7mv";
   }.${system};
 
   sourceRoot = {
@@ -33,7 +33,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.55.0";
+    version = "1.55.1";
     pname = "vscodium";
 
     executableName = "codium";
