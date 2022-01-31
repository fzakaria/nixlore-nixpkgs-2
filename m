From: "Gordias" <gordias@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] change package platforms to linux
Date: Mon, 31 Jan 2022 18:37:37 +0000
Message-ID: <157557.patch.bb2f4471be0a@nixpkgs.nixlore.dev>
In-Reply-To: <157557@nixpkgs.nixlore.dev>
References: <157557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157557/commits/bb2f4471be0a85630d8bbe8185686623e3992fad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package does not build on `darwin`, see https://github.com/NixOS/nixpkgs/pull/156351#pullrequestreview-860432781
---
 pkgs/applications/version-management/got/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
index 50e826174792..7464dcfb73a8 100644
--- a/pkgs/applications/version-management/got/default.nix
+++ b/pkgs/applications/version-management/got/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://gameoftrees.org";
     license = licenses.isc;
-    platforms = platforms.all;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ abbe ];
   };
 }
