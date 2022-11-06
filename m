From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvtop: add anthonyroussel to maintainers
Date: Sun, 06 Nov 2022 20:01:21 +0000
Message-ID: <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
In-Reply-To: <199894@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894/commits/22a77842fcb38137fdc16438df4d95712cb4705c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
index 97712207467b..053437dc3e95 100644
--- a/pkgs/tools/system/nvtop/default.nix
+++ b/pkgs/tools/system/nvtop/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/Syllo/nvtop/releases/tag/${version}";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ willibutz gbtb ];
+    maintainers = with maintainers; [ willibutz gbtb anthonyroussel ];
     mainProgram = "nvtop";
   };
 }
