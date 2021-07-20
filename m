From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/fnm/default.nix
Date: Tue, 20 Jul 2021 14:23:17 +0000
Message-ID: <130788.patch.5f88a593af19@nixpkgs.nixlore.dev>
In-Reply-To: <130788@nixpkgs.nixlore.dev>
References: <130788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130788/commits/5f88a593af19d41f6f283d544e7b1900de5860a3
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fnm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/fnm/default.nix b/pkgs/development/tools/fnm/default.nix
index 0cd9e3b56c3b..a11163385893 100644
--- a/pkgs/development/tools/fnm/default.nix
+++ b/pkgs/development/tools/fnm/default.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Fast and simple Node.js version manager";
     homepage = "https://github.com/Schniz/fnm";
-    license = lib.licenses.gpl3Only;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ kidonng ];
   };
 }
