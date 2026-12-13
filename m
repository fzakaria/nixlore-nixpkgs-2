From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fex: 2612 -> 2612.1
Date: Sun, 13 Dec 2026 08:52:00 +0000
Message-ID: <601748.patch.16382b0a4cbe@nixpkgs.nixlore.dev>
In-Reply-To: <601748@nixpkgs.nixlore.dev>
References: <601748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601748/commits/16382b0a4cbe3d8084aedebccdfa30b7549f2679
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fe/fex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 664952e2a3ca..75d128a394e3 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -99,13 +99,13 @@ let
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "fex";
-  version = "2612";
+  version = "2612.1";
 
   src = fetchFromGitHub {
     owner = "FEX-Emu";
     repo = "FEX";
     tag = "FEX-${finalAttrs.version}";
-    hash = "sha256-W89ztTxf3JE8tuzHzmSa6krheiBYoteaTgLAtexnqvw=";
+    hash = "sha256-G9SwauE/EIPFmMRYfDWCbAFa2Wyaym0KVXHhOg1T3zU=";
 
     leaveDotGit = true;
     postFetch = ''
