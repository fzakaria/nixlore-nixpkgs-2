From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] odoo15: remove updatescript
Date: Thu, 24 Aug 2023 01:28:33 +0000
Message-ID: <251071.patch.e0b74ead2d45@nixpkgs.nixlore.dev>
In-Reply-To: <251071@nixpkgs.nixlore.dev>
References: <251071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251071/commits/e0b74ead2d458e286d359639db9971a8682682c1
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/finance/odoo/odoo15.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/finance/odoo/odoo15.nix b/pkgs/applications/finance/odoo/odoo15.nix
index b3c66c60c6b6c..675264e42a38a 100644
--- a/pkgs/applications/finance/odoo/odoo15.nix
+++ b/pkgs/applications/finance/odoo/odoo15.nix
@@ -109,7 +109,6 @@ in python.pkgs.buildPythonApplication rec {
   dontStrip = true;
 
   passthru = {
-    updateScript = ./update.sh;
     tests = { inherit (nixosTests) odoo15; };
   };
 
