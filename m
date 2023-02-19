From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erdtree: set meta.mainProgram
Date: Sun, 19 Feb 2023 16:42:14 +0000
Message-ID: <217182.patch.3ba21fc8f82d@nixpkgs.nixlore.dev>
In-Reply-To: <217182@nixpkgs.nixlore.dev>
References: <217182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217182/commits/3ba21fc8f82db02887963450b71262528e72be2a
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/erdtree/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/erdtree/default.nix b/pkgs/tools/system/erdtree/default.nix
index ddca2f106b49..7cd1deb3ced6 100644
--- a/pkgs/tools/system/erdtree/default.nix
+++ b/pkgs/tools/system/erdtree/default.nix
@@ -21,5 +21,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/solidiquis/erdtree";
     license = licenses.mit;
     maintainers = with maintainers; [ zendo ];
+    mainProgram = "et";
   };
 }
