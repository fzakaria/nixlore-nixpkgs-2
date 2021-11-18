From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gistyc: add tests
Date: Thu, 18 Nov 2021 21:55:25 +0000
Message-ID: <146547.patch.3a2f6a79e044@nixpkgs.nixlore.dev>
In-Reply-To: <146547@nixpkgs.nixlore.dev>
References: <146547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146547/commits/3a2f6a79e044dcd075414ef9f3558487430cdccd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gistyc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gistyc/default.nix b/pkgs/development/python-modules/gistyc/default.nix
index 2f49552df236..51003101abde 100644
--- a/pkgs/development/python-modules/gistyc/default.nix
+++ b/pkgs/development/python-modules/gistyc/default.nix
@@ -21,6 +21,10 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonImportsCheck = [
+    "gistyc"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/ThomasAlbin/gistyc";
     description = "A Python based GitHub GIST management tool";
