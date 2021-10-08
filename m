From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remkrom: add meta.mainProgram
Date: Fri, 08 Oct 2021 08:08:56 +0000
Message-ID: <140951.patch.19438d7d3718@nixpkgs.nixlore.dev>
In-Reply-To: <140951@nixpkgs.nixlore.dev>
References: <140951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140951/commits/19438d7d371888ef09fb4c90217a2ca0e4670b4d
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/knightos/mkrom/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/knightos/mkrom/default.nix b/pkgs/development/tools/knightos/mkrom/default.nix
index 21caa5b8b32a..af40a1a95ef6 100644
--- a/pkgs/development/tools/knightos/mkrom/default.nix
+++ b/pkgs/development/tools/knightos/mkrom/default.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation rec {
     license     = licenses.mit;
     maintainers = with maintainers; [ siraben ];
     platforms   = platforms.all;
+    mainProgram = "remkrom";
   };
 }
