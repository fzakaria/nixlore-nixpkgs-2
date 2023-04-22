From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmtoy: unstable-2022-12-23 -> unstable-2023-04-18
Date: Sat, 22 Apr 2023 02:38:55 +0000
Message-ID: <227539.patch.53a71726795e@nixpkgs.nixlore.dev>
In-Reply-To: <227539@nixpkgs.nixlore.dev>
References: <227539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227539/commits/53a71726795e437e14a49d3fcf9b976e37f06de2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/fmtoy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/fmtoy/default.nix b/pkgs/tools/audio/fmtoy/default.nix
index 69a0f570d3bc..d9336825fcb6 100644
--- a/pkgs/tools/audio/fmtoy/default.nix
+++ b/pkgs/tools/audio/fmtoy/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fmtoy";
-  version = "unstable-2022-12-23";
+  version = "unstable-2023-04-18";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "fmtoy";
-    rev = "78b61b5e9bc0c6874962dc4040456581c9999b36";
-    sha256 = "r5zbr6TCxzDiQvDsLQu/QwNfem1K4Ahaji0yIz/2yl0=";
+    rev = "5abcc3fde26b62ac5af208b61e08ca0899f1ccaa";
+    sha256 = "AoopWWwY+kasHvA3PXJuSlmogKm6pPmclxs1phVw8Hw=";
   };
 
   postPatch = ''
