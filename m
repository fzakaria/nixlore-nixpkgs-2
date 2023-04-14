From: "Not-Leader" <73873702+Not-Leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rename sha256 to hash and reorder it with fetchSubmodules
Date: Fri, 14 Apr 2023 16:29:00 +0000
Message-ID: <226174.patch.05207f4addb5@nixpkgs.nixlore.dev>
In-Reply-To: <226174@nixpkgs.nixlore.dev>
References: <226174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226174/commits/05207f4addb5b21d4dfde184821259019342de5d
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/ezquake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ezquake/default.nix b/pkgs/games/ezquake/default.nix
index e2b114d73024..e9b173909a85 100644
--- a/pkgs/games/ezquake/default.nix
+++ b/pkgs/games/ezquake/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
     owner = "QW-Group";
     repo = pname + "-source";
     rev = version;
-    sha256 = "sha256-mi/VDSZ+ybEAaZOhBGh/cSnrRUAB/h+WQZ4Aml0UfW4=";
     fetchSubmodules = true;
+    hash = "sha256-mi/VDSZ+ybEAaZOhBGh/cSnrRUAB/h+WQZ4Aml0UfW4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
