From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jflap: add yuu as maintainer
Date: Sat, 21 May 2022 16:34:05 +0000
Message-ID: <173905.patch.155b98f375eb@nixpkgs.nixlore.dev>
In-Reply-To: <173905@nixpkgs.nixlore.dev>
References: <173905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173905/commits/155b98f375ebd980f11210e5630b82438648fd26
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/programming/jflap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/programming/jflap/default.nix b/pkgs/applications/science/programming/jflap/default.nix
index 25851844583a..0559f8922787 100644
--- a/pkgs/applications/science/programming/jflap/default.nix
+++ b/pkgs/applications/science/programming/jflap/default.nix
@@ -64,7 +64,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://www.jflap.org/";
     license = licenses.unfree;
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    maintainers = [ maintainers.grnnja ];
+    maintainers = with maintainers; [ grnnja yuu ];
     platforms = jre8.meta.platforms;
   };
 }
