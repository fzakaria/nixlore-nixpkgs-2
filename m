From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unihan-database: 12.1.0 -> 14.0.0
Date: Sat, 02 Jul 2022 07:19:03 +0000
Message-ID: <179866.patch.d70639d38ccd@nixpkgs.nixlore.dev>
In-Reply-To: <179866@nixpkgs.nixlore.dev>
References: <179866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179866/commits/d70639d38ccd39155c0eeaf387f7141e48be51a9
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/unihan-database/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/unihan-database/default.nix b/pkgs/data/misc/unihan-database/default.nix
index 02632b926448..8fb065d6b00d 100644
--- a/pkgs/data/misc/unihan-database/default.nix
+++ b/pkgs/data/misc/unihan-database/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "unihan-database";
-  version = "12.1.0";
+  version = "14.0.0";
 
   src = fetchurl {
     url = "https://www.unicode.org/Public/zipped/${version}/Unihan.zip";
-    sha256 = "1kfdhgg2gm52x3s07bijb5cxjy0jxwhd097k5lqhvzpznprm6ibf";
+    hash = "sha256-KuRRmyuCzU0VN5wX5Xv7EsM8D1TaSXfeA7KwS88RhS0=";
   };
 
   nativeBuildInputs = [
