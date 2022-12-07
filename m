From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.73.1 -> 1.74.0
Date: Wed, 07 Dec 2022 21:09:48 +0000
Message-ID: <205042.patch.55809fd45ec4@nixpkgs.nixlore.dev>
In-Reply-To: <205042@nixpkgs.nixlore.dev>
References: <205042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205042/commits/55809fd45ec41544094973700086acd9b849a039
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 5f7204012762..cd0faa36478f 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -18,17 +18,17 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "1m5mz6wdrivqrw699iivvh62bdn4yzm6hmph455sdyvk5icq59dq";
-    x86_64-darwin = "1zn0h9p05kb3fcn816fpxh8asaglycjmpiwkrmxd0s8jwjq7m4gn";
-    aarch64-linux = "1gs810iz08jxqfhcgi6ab41m46ib5h3m7i3pnyvlimxx99r5lirf";
-    aarch64-darwin = "1dvasr1h28snxi33m6yx95pp3jd4irwy6yav4ilwrcl22cf6ybvi";
-    armv7l-linux = "1j5vrpdaqihcr02pdsd5nz07zsk0027xmkfp30npnjy1gjrjvnim";
+    x86_64-linux = "1s5wmrdnf95dr2di6jvnbxh97swvwdi3c1dlxry66ka5k9wxrgn4";
+    x86_64-darwin = "1d5hrqs6m0n1h0zz2za16rrii5bnmx01cwn26qda4ha9nxaljvqw";
+    aarch64-linux = "186wqjc01ki0cxj584nqf0aa57d0g83132cfszvdjkfshvybnm33";
+    aarch64-darwin = "0b0q3khws22rqwrb3yrw92drh830wsi7qcq13z0cb62mhcdv2if4";
+    armv7l-linux = "0qa70qxygv3zjsk4lagbd6kkrzfagkhyrzmd7q4c5948gd5gp08m";
   }.${system} or throwSystem;
 in
   callPackage ./generic.nix rec {
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.73.1";
+    version = "1.74.0";
     pname = "vscode";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
