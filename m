From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harfbuzz: add erictapen as maintainer
Date: Sun, 14 Nov 2021 23:07:07 +0000
Message-ID: <146043.patch.2be9c8ae55ec@nixpkgs.nixlore.dev>
In-Reply-To: <146043@nixpkgs.nixlore.dev>
References: <146043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146043/commits/2be9c8ae55ecef39fe3a2613dd7a0917730ad4f1
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/harfbuzz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index ada8153e0332..0ceb2e3c2f10 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "An OpenType text shaping engine";
     homepage = "https://harfbuzz.github.io/";
-    maintainers = [ maintainers.eelco ];
+    maintainers = with maintainers; [ eelco erictapen ];
     license = licenses.mit;
     platforms = with platforms; linux ++ darwin;
   };
