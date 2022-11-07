From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] nvtop: set meta.mainProgram
Date: Mon, 07 Nov 2022 18:04:09 +0000
Message-ID: <200062.patch.9f77b488b59d@nixpkgs.nixlore.dev>
In-Reply-To: <200062@nixpkgs.nixlore.dev>
References: <200062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200062/commits/9f77b488b59dd33daecbc19025198db6fe539150
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
index 2240d72235ff..621d51a4a55c 100644
--- a/pkgs/tools/system/nvtop/default.nix
+++ b/pkgs/tools/system/nvtop/default.nix
@@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ willibutz gbtb ];
+    mainProgram = "nvtop";
   };
 }
