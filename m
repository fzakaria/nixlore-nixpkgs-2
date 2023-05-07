From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] harmonia: drop fab
Date: Sun, 07 May 2023 16:59:10 +0000
Message-ID: <230550.patch.115cd57ab52b@nixpkgs.nixlore.dev>
In-Reply-To: <230550@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550/commits/115cd57ab52bc11415e53a2a176f3e6be8d2c6d2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/package-management/harmonia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
index 9a7fd49edf18..01155ebbf191 100644
--- a/pkgs/tools/package-management/harmonia/default.nix
+++ b/pkgs/tools/package-management/harmonia/default.nix
@@ -41,6 +41,6 @@ rustPlatform.buildRustPackage rec {
     description = "Nix binary cache";
     homepage = "https://github.com/nix-community/harmonia";
     license = licenses.mit;
-    maintainers = with maintainers; [ fab mic92 ];
+    maintainers = with maintainers; [ mic92 ];
   };
 }
