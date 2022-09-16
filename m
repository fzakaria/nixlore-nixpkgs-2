From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.dbus-signature-pyparsing: add pythonImportsCheck
Date: Fri, 16 Sep 2022 14:30:08 +0000
Message-ID: <191501.patch.7e213e5510d2@nixpkgs.nixlore.dev>
In-Reply-To: <191501@nixpkgs.nixlore.dev>
References: <191501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191501/commits/7e213e5510d2f300dd73168f9a3acf4393832115
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-signature-pyparsing/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix b/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix
index 659fcc3ed59d..8b0eb3f3cf97 100644
--- a/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix
+++ b/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage rec {
     hs-dbus-signature
   ];
 
+  pythonImportsCheck = [ "dbus_signature_pyparsing" ];
+
   meta = with lib; {
     description = "A Parser for a D-Bus Signature";
     homepage = "https://github.com/stratis-storage/dbus-signature-pyparsing";
