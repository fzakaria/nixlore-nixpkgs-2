From: "Florian Pester" <florian.pester@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-miio: unmark as broken
Date: Sat, 31 Oct 2020 06:07:58 +0000
Message-ID: <102210.patch.2638f1634ed4@nixpkgs.nixlore.dev>
In-Reply-To: <102210@nixpkgs.nixlore.dev>
References: <102210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102210/commits/2638f1634ed4141d92140aa2bfe6270d8d803a0c
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-miio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
index ca64a7fb529c..6bd140ae5b4c 100644
--- a/pkgs/development/python-modules/python-miio/default.nix
+++ b/pkgs/development/python-modules/python-miio/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage rec {
   '';
 
   meta = with stdenv.lib; {
-    broken = true;
     description = "Python library for interfacing with Xiaomi smart appliances";
     homepage = "https://github.com/rytilahti/python-miio";
     license = licenses.gpl3;
