From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ants: update `meta` attributes
Date: Sat, 02 Sep 2023 12:10:17 +0000
Message-ID: <252932.patch.ad1e8a5b434b@nixpkgs.nixlore.dev>
In-Reply-To: <252932@nixpkgs.nixlore.dev>
References: <252932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252932/commits/ad1e8a5b434b8be9bf5a4db6680d7c2032676c98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/ants/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/ants/default.nix b/pkgs/applications/science/biology/ants/default.nix
index 16e20b6790e52..b6c679178e771 100644
--- a/pkgs/applications/science/biology/ants/default.nix
+++ b/pkgs/applications/science/biology/ants/default.nix
@@ -43,9 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://github.com/ANTsX/ANTs/releases/tag/v${finalAttrs.version}";
     description = "Advanced normalization toolkit for medical image registration and other processing";
     homepage = "https://github.com/ANTsX/ANTs";
-    license = lib.licenses.bsd3;
+    license = lib.licenses.asl20;
+    mainProgram = "antsRegistration";
     maintainers = with lib.maintainers; [ bcdarwin ];
     platforms = lib.platforms.unix;
   };
