From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hipsolver: 5.4.2 -> 5.4.4
Date: Fri, 21 Apr 2023 19:53:34 +0000
Message-ID: <227491.patch.9b6be5519d90@nixpkgs.nixlore.dev>
In-Reply-To: <227491@nixpkgs.nixlore.dev>
References: <227491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227491/commits/9b6be5519d90e4217d581384e624a29730a88019
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hipsolver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hipsolver/default.nix b/pkgs/development/libraries/hipsolver/default.nix
index 04db8f4217d3..0b7f3edc358d 100644
--- a/pkgs/development/libraries/hipsolver/default.nix
+++ b/pkgs/development/libraries/hipsolver/default.nix
@@ -18,7 +18,7 @@
 # Can also use cuSOLVER
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsolver";
-  version = "5.4.2";
+  version = "5.4.4";
 
   outputs = [
     "out"
