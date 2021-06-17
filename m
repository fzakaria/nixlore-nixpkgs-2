From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tensorflow-lite: quote CXXSTANDARD value
Date: Thu, 17 Jun 2021 12:38:22 +0000
Message-ID: <127209.patch.00c1a942c195@nixpkgs.nixlore.dev>
In-Reply-To: <127209@nixpkgs.nixlore.dev>
References: <127209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127209/commits/00c1a942c195c61147131aa2ac39fbe5e92a2135
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/tensorflow-lite/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
index d512ee965eb5..cf2346bad271 100644
--- a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
@@ -150,7 +150,7 @@ stdenv.mkDerivation rec {
       # such and would be used in dependents like libedgetpu
       buildFlagsArray+=(
         INCLUDES="-I $PWD ${includes}"
-        CXXSTANDARD=-std=c++17
+        CXXSTANDARD="-std=c++17"
         TARGET_TOOLCHAIN_PREFIX=""
         -j$NIX_BUILD_CORES
         all)
