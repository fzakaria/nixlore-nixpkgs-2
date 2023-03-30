From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gallia: relax aiofiles constraint
Date: Thu, 30 Mar 2023 08:58:32 +0000
Message-ID: <223891.patch.2c1f99f38e01@nixpkgs.nixlore.dev>
In-Reply-To: <223891@nixpkgs.nixlore.dev>
References: <223891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223891/commits/2c1f99f38e01102cedcc0e4c01a6d1cb7a37e1b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gallia/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
index 438c22f0046c..715f9fe885e0 100644
--- a/pkgs/tools/security/gallia/default.nix
+++ b/pkgs/tools/security/gallia/default.nix
@@ -18,6 +18,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "aiofiles"
     "msgspec"
   ];
 
