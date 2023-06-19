From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maskromtool: 2023-05-30 -> 2023-06-17
Date: Mon, 19 Jun 2023 03:22:49 +0000
Message-ID: <238505.patch.5fe5c1046e05@nixpkgs.nixlore.dev>
In-Reply-To: <238505@nixpkgs.nixlore.dev>
References: <238505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238505/commits/5fe5c1046e05a8e11d637c06ac66ea10343efd34
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/maskromtool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/maskromtool/default.nix b/pkgs/tools/graphics/maskromtool/default.nix
index 9f0978c3e99c..cee7d3726cb2 100644
--- a/pkgs/tools/graphics/maskromtool/default.nix
+++ b/pkgs/tools/graphics/maskromtool/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "maskromtool";
-  version = "2023-05-30";
+  version = "2023-06-17";
 
   src = fetchFromGitHub {
     owner = "travisgoodspeed";
     repo = "maskromtool";
     rev = "v${version}";
-    hash = "sha256-HiP9igrq9rmW7MxdTdOsJ86j/Ccxb2lFTaIJfyUW7Bo=";
+    hash = "sha256-NumMO9whM5ZdEtxI3gjp2Ky2b8/rjPSiD9G/95xJk1o=";
   };
 
   buildInputs = [
