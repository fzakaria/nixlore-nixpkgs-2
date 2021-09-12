From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/backup/android-backup-extractor/default.nix
Date: Sun, 12 Sep 2021 11:40:54 +0000
Message-ID: <137516.patch.d901e680b6a5@nixpkgs.nixlore.dev>
In-Reply-To: <137516@nixpkgs.nixlore.dev>
References: <137516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137516/commits/d901e680b6a57412aeafb5cb93d2d60eede32f22
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/android-backup-extractor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/android-backup-extractor/default.nix b/pkgs/tools/backup/android-backup-extractor/default.nix
index 691072dd1a22..8572efe6107f 100644
--- a/pkgs/tools/backup/android-backup-extractor/default.nix
+++ b/pkgs/tools/backup/android-backup-extractor/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "20210909062443-4c55371";
 
   src = fetchurl {
-    url = "https://github.com/nelenkov/${pname}/releases/download/${version}/abe.jar";
+    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/${version}/abe.jar";
     sha256 = "0ms241kb4h9y9apr637sb4kw5mml40c1ac0q4jcxhnwr3dr05w1q";
   };
 
