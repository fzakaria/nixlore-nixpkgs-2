From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] augeas: use HTTPS for homepage
Date: Thu, 12 Jan 2023 12:31:26 +0000
Message-ID: <210346.patch.5772ed0d87df@nixpkgs.nixlore.dev>
In-Reply-To: <210346@nixpkgs.nixlore.dev>
References: <210346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210346/commits/5772ed0d87df5fd1b1c9cdb3b92655ac0bf37b5f
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/augeas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/augeas/default.nix b/pkgs/tools/system/augeas/default.nix
index 5d9216763915..b8991634c0d5 100644
--- a/pkgs/tools/system/augeas/default.nix
+++ b/pkgs/tools/system/augeas/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Configuration editing tool";
     license = licenses.lgpl21Only;
-    homepage = "http://augeas.net/";
+    homepage = "https://augeas.net/";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.unix;
   };
