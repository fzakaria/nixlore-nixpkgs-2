From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: add darwin support
Date: Fri, 02 Dec 2022 19:45:32 +0000
Message-ID: <204166.patch.0809a9923745@nixpkgs.nixlore.dev>
In-Reply-To: <204166@nixpkgs.nixlore.dev>
References: <204166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204166/commits/0809a9923745375d1f1874bd5c5fb689f1226ce5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index eb55297f643b..b381210075e3 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -88,6 +88,6 @@ stdenv.mkDerivation rec {
 
     maintainers = with lib.maintainers; [ eelco delroth ];
 
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
