From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocsparse: 5.4.1 -> 5.4.2
Date: Wed, 18 Jan 2023 08:40:18 +0000
Message-ID: <211353.patch.3f12a2ac6e87@nixpkgs.nixlore.dev>
In-Reply-To: <211353@nixpkgs.nixlore.dev>
References: <211353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211353/commits/3f12a2ac6e8710a02ad9cebdd189a80945d50dd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocsparse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rocsparse/default.nix b/pkgs/development/libraries/rocsparse/default.nix
index 0edb0bd14e5e..3223a1a18aa2 100644
--- a/pkgs/development/libraries/rocsparse/default.nix
+++ b/pkgs/development/libraries/rocsparse/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsparse";
-  version = "5.4.1";
+  version = "5.4.2";
 
   outputs = [
     "out"
