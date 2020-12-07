From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] sc-controller: unbreak
Date: Mon, 07 Dec 2020 01:54:35 +0000
Message-ID: <106129.patch.dcfaeeabb9f1@nixpkgs.nixlore.dev>
In-Reply-To: <106129@nixpkgs.nixlore.dev>
References: <106129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106129/commits/dcfaeeabb9f1d4ef5f3cb09693926c3315bb5ecc
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/sc-controller/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
index 23c5e3f9dc8c..ff5fb6e5ee76 100644
--- a/pkgs/misc/drivers/sc-controller/default.nix
+++ b/pkgs/misc/drivers/sc-controller/default.nix
@@ -55,7 +55,6 @@ buildPythonApplication rec {
   meta = with lib; {
     homepage    = "https://github.com/kozec/sc-controller";
     # donations: https://www.patreon.com/kozec
-    broken = true;
     description = "User-mode driver and GUI for Steam Controller and other controllers";
     license     = licenses.gpl2;
     platforms   = platforms.linux;
