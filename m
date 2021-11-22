From: "johnbcoughlin" <johnbcoughlin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add aarch64-darwin to platforms list
Date: Mon, 22 Nov 2021 20:12:41 +0000
Message-ID: <147039.patch.c7d9223c5d3a@nixpkgs.nixlore.dev>
In-Reply-To: <147039@nixpkgs.nixlore.dev>
References: <147039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147039/commits/c7d9223c5d3a3d3e47d990db7cebebe89343dc32
X-GitHub-Login: johnbcoughlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 9e9e5c28e5ef..9dd439fe8e93 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -51,6 +51,6 @@ stdenv.mkDerivation rec {
     downloadPage = "https://app-updates.agilebits.com/product_history/CLI";
     maintainers = with maintainers; [ joelburget marsam ];
     license = licenses.unfree;
-    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
+    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
   };
 }
