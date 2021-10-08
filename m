From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remkrom: add meta.mainProgram
Date: Fri, 08 Oct 2021 08:22:47 +0000
Message-ID: <140955.patch.0bd4ce05b3c5@nixpkgs.nixlore.dev>
In-Reply-To: <140955@nixpkgs.nixlore.dev>
References: <140955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140955/commits/0bd4ce05b3c5f92fa18634e7523f361127eff268
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/knightos/mkrom/default.nix   | 1 -
 pkgs/development/tools/knightos/remkrom/default.nix | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/knightos/mkrom/default.nix b/pkgs/development/tools/knightos/mkrom/default.nix
index af40a1a95ef6..21caa5b8b32a 100644
--- a/pkgs/development/tools/knightos/mkrom/default.nix
+++ b/pkgs/development/tools/knightos/mkrom/default.nix
@@ -23,6 +23,5 @@ stdenv.mkDerivation rec {
     license     = licenses.mit;
     maintainers = with maintainers; [ siraben ];
     platforms   = platforms.all;
-    mainProgram = "remkrom";
   };
 }
diff --git a/pkgs/development/tools/knightos/remkrom/default.nix b/pkgs/development/tools/knightos/remkrom/default.nix
index 837006d1bf8d..bfc01c469b59 100644
--- a/pkgs/development/tools/knightos/remkrom/default.nix
+++ b/pkgs/development/tools/knightos/remkrom/default.nix
@@ -18,5 +18,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/siraben/remkrom";
     license = licenses.mit;
     maintainers = with maintainers; [ siraben ];
+    mainProgram = "remkrom";
   };
 }
