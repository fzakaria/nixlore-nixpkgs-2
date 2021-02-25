From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spirv-headers: 1.5.3 -> 2020-01-27
Date: Thu, 25 Feb 2021 14:37:56 +0000
Message-ID: <114366.patch.9e9062b54c2b@nixpkgs.nixlore.dev>
In-Reply-To: <114366@nixpkgs.nixlore.dev>
References: <114366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114366/commits/9e9062b54c2b3bd6266d46b488d4a128c9582363
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spirv-headers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
index 9d464f7300ae..6d34418e1c0a 100644
--- a/pkgs/development/libraries/spirv-headers/default.nix
+++ b/pkgs/development/libraries/spirv-headers/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-headers";
-  version = "1.5.3";
+  version = "2020-01-27";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = version;
-    sha256 = "069sivqajp7z4p44lmrz23lvf237xpkjxd4lzrg27836pwqcz9bj";
+    rev = "faa570afbc91ac73d594d787486bcf8f2df1ace0";
+    sha256 = "jgjBTkPTGl4aU4nk/ZdLHUneC5/o3PCCnlmbCtQjLsY=";
   };
 
   nativeBuildInputs = [ cmake ];
