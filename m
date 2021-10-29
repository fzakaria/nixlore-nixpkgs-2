From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-backup-extractor: 20210909062443-4c55371 -> 20211009062527-4c55371
Date: Fri, 29 Oct 2021 01:01:52 +0000
Message-ID: <143514.patch.d67c73cea3be@nixpkgs.nixlore.dev>
In-Reply-To: <143514@nixpkgs.nixlore.dev>
References: <143514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143514/commits/d67c73cea3bed8a308004a43f2f9394c163f142a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/android-backup-extractor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/android-backup-extractor/default.nix b/pkgs/tools/backup/android-backup-extractor/default.nix
index 8572efe6107f..a57a6fdcd938 100644
--- a/pkgs/tools/backup/android-backup-extractor/default.nix
+++ b/pkgs/tools/backup/android-backup-extractor/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "android-backup-extractor";
-  version = "20210909062443-4c55371";
+  version = "20211009062527-4c55371";
 
   src = fetchurl {
     url = "https://github.com/nelenkov/android-backup-extractor/releases/download/${version}/abe.jar";
-    sha256 = "0ms241kb4h9y9apr637sb4kw5mml40c1ac0q4jcxhnwr3dr05w1q";
+    sha256 = "sha256-cigOKgqziAPHZIYqIk+er42b5sKDjGbH5NobBFFAsUM=";
   };
 
   dontUnpack = true;
