From: "Alexander Bich" <code@quyse.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a52dec: fix src url
Date: Wed, 27 Oct 2021 08:05:15 +0000
Message-ID: <143086.patch.9a3abb23cff6@nixpkgs.nixlore.dev>
In-Reply-To: <143086@nixpkgs.nixlore.dev>
References: <143086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143086/commits/9a3abb23cff6eafe020dc79b4b3f767862f96b9b
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/a52dec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
index 1322ec10eb17..921e90e3025a 100644
--- a/pkgs/development/libraries/a52dec/default.nix
+++ b/pkgs/development/libraries/a52dec/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "0.7.4";
 
   src = fetchurl {
-    url = "https://liba52.sourceforge.net/files/${pname}-${version}.tar.gz";
+    url = "https://liba52.sourceforge.io/files/${pname}-${version}.tar.gz";
     sha256 = "oh1ySrOzkzMwGUNTaH34LEdbXfuZdRPu9MJd5shl7DM=";
   };
 
