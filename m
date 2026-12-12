From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenmath: 351 -> 352
Date: Sat, 12 Dec 2026 19:50:44 +0000
Message-ID: <601504.patch.e8cb05b79cd3@nixpkgs.nixlore.dev>
In-Reply-To: <601504@nixpkgs.nixlore.dev>
References: <601504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601504/commits/e8cb05b79cd35bef26ff2fc4738eef3374518d73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenmath/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
index 7d277c7adae8..2b4f4b156438 100644
--- a/pkgs/by-name/ei/eigenmath/package.nix
+++ b/pkgs/by-name/ei/eigenmath/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eigenmath";
-  version = "351";
+  version = "352";
 
   src = fetchFromGitHub {
     owner = "georgeweigt";
     repo = "eigenmath";
     tag = finalAttrs.version;
-    hash = "sha256-V8HNzbNg/YfE9KPPBEeXw5oOkG97AgQcBKDzAAjFvnA=";
+    hash = "sha256-VG6LnQltsj0/kHXp8SqEiQQ5WgrLEJ4+9hZIaEocnWE=";
   };
 
   checkPhase =
