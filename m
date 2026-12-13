From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vita3k: 4501 -> 4594
Date: Sun, 13 Dec 2026 09:25:50 +0000
Message-ID: <601758.patch.5c4b447811fe@nixpkgs.nixlore.dev>
In-Reply-To: <601758@nixpkgs.nixlore.dev>
References: <601758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601758/commits/5c4b447811fe0e0a24ebd48264c50a2b00c066ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vita3k/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 3e8a50c92d35..097e99e244b3 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -27,7 +27,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "vita3k";
-  version = "4501";
+  version = "4594";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,9 +35,9 @@ clangStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Vita3K";
     repo = "Vita3K";
-    rev = "0d3373810bdc5a89c136d5eda77fa274d2553137";
+    rev = "90737a3c3d2f56087b670957d90756fdda3aa567";
     fetchSubmodules = true;
-    hash = "sha256-xzm7rOOdAId66jwUjAV0LhX+8thTIsqA01yMx0WZH9Q=";
+    hash = "sha256-F0IPQbXhPMTRZrPZxAYLFW1EqPZ9+0zmq136LWK/Kp0=";
   };
 
   patches = [
