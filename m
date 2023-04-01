From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chia: 1.7.0 -> 1.7.1
Date: Sat, 01 Apr 2023 16:32:49 +0000
Message-ID: <224240.patch.62dd4a35c8db@nixpkgs.nixlore.dev>
In-Reply-To: <224240@nixpkgs.nixlore.dev>
References: <224240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224240/commits/62dd4a35c8dbdc2c066527938bbf41d58d5128f0
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/chia/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
index a07a0ea1e281..8f73352d4640 100644
--- a/pkgs/applications/blockchains/chia/default.nix
+++ b/pkgs/applications/blockchains/chia/default.nix
@@ -6,14 +6,14 @@
 
 let chia = python3Packages.buildPythonApplication rec {
   pname = "chia";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "chia-blockchain";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-hsh2HHpm103JfUTPwk+8zIkhVrglIP8xMovFIibn8+g=";
+    hash = "sha256-jrv2/59PL/x/FG/m4YcIlQ/bnzwzwY5qPzL9KB8v/wk=";
   };
 
   postPatch = ''
@@ -34,6 +34,7 @@ let chia = python3Packages.buildPythonApplication rec {
     aiofiles
     aiohttp
     aiosqlite
+    anyio
     bitstring
     blspy
     chiapos
