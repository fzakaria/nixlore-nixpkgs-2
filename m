From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix pkg-config typo
Date: Sun, 19 Jun 2022 08:08:40 +0000
Message-ID: <178213.patch.957838ed5747@nixpkgs.nixlore.dev>
In-Reply-To: <178213@nixpkgs.nixlore.dev>
References: <178213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178213/commits/957838ed57470896b969e185c96042662f22eae5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/em100/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/em100/default.nix b/pkgs/misc/drivers/em100/default.nix
index d03ec3d6ba34..3943b34b3762 100644
--- a/pkgs/misc/drivers/em100/default.nix
+++ b/pkgs/misc/drivers/em100/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
   ];
 
   buildInputs = [
