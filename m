From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] fixup! python3Packages.txtai: init at 5.0.0
Date: Mon, 10 Oct 2022 19:43:40 +0000
Message-ID: <195402.patch.5dd210faf10d@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/5dd210faf10dd5f279bc912fba81918b764943ec
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/txtai/default.nix          | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 9a9d266700bf..f24bdaf25c60 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -32,6 +32,15 @@
 , soundfile
 , tika
 , timm
+, annoy
+, hnswlib
+, pymagnitute-lite
+, scikit-learn
+, sentence-transformers
+, croniter
+, openpyxl
+, requests
+, xmltodict
 }:
 let
   extras = {
@@ -56,7 +65,24 @@ let
       tika
       timm
     ];
+    similarity = [
+      annoy
+      fasttext
+      hnswlib
+      pymagnitute-lite
+      scikit-learn
+      sentence-transformers
+    ];
+    workflow = [
+      libcloud
+      croniter
+      openpyxl
+      pandas
+      pillow
+      requests
+      xmltodict
 
+    ];
   };
 in
 buildPythonPackage rec {
