From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgf3: 3.1.9a -> 3.1.10
Date: Thu, 19 Jan 2023 09:45:27 +0000
Message-ID: <211549.patch.99141a8dbd67@nixpkgs.nixlore.dev>
In-Reply-To: <211549@nixpkgs.nixlore.dev>
References: <211549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211549/commits/99141a8dbd67babd17a1ff19ae42763ea1eb3036
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/pgf-tikz/pgf-3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/pgf-tikz/pgf-3.x.nix b/pkgs/tools/typesetting/tex/pgf-tikz/pgf-3.x.nix
index c40e54a41332..6fabce3d7316 100644
--- a/pkgs/tools/typesetting/tex/pgf-tikz/pgf-3.x.nix
+++ b/pkgs/tools/typesetting/tex/pgf-tikz/pgf-3.x.nix
@@ -5,13 +5,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pgf";
-  version = "3.1.9a";
+  version = "3.1.10";
 
   src = fetchFromGitHub {
     owner = "pgf-tikz";
     repo = "pgf";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-7FBaDEaCpiiLMcHWGv5AnUNc5AFqtm5o/R9bJePIomk=";
+    hash = "sha256-/zU2aTV39XpQhSpHVi8pBNsaAshcIhl6s+vOL1SO3Vw=";
   };
 
   dontConfigure = true;
