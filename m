From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polymc: 1.0.6 -> 1.1
Date: Sun, 13 Mar 2022 18:57:39 +0000
Message-ID: <164033.patch.54671cfef034@nixpkgs.nixlore.dev>
In-Reply-To: <164033@nixpkgs.nixlore.dev>
References: <164033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164033/commits/54671cfef0347d2cded1f988081c49cfddc4042f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/polymc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
index 0d63a8ad5f91..ec1bc58ed570 100644
--- a/pkgs/games/polymc/default.nix
+++ b/pkgs/games/polymc/default.nix
@@ -16,13 +16,13 @@
 
 mkDerivation rec {
   pname = "polymc";
-  version = "1.0.6";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "PolyMC";
     repo = "PolyMC";
     rev = version;
-    sha256 = "sha256-KgLWbZxtxTpuFdMOJNyADYw9rMWoLgczrbSrH4qv6NI=";
+    sha256 = "sha256-p5vbpNZI/JiQJclEo/Pu/46qVul+3DAzaoow8jabHrI=";
     fetchSubmodules = true;
   };
 
