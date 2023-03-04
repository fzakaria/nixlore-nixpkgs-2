From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python310Packages.dtschema: add pythonImportsCheck
Date: Sat, 04 Mar 2023 15:13:32 +0000
Message-ID: <219511.patch.78409f3c62fa@nixpkgs.nixlore.dev>
In-Reply-To: <219511@nixpkgs.nixlore.dev>
References: <219511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219511/commits/78409f3c62fa8cbe4b8bb70859f832972201751f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtschema/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index 377c315d9d92..cb043872a82c 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage rec {
     rfc3987
   ];
 
+  pythonImportsCheck = [
+    "dtschema"
+  ];
+
   meta = with lib; {
     description = "Tooling for devicetree validation using YAML and jsonschema";
     homepage = "https://github.com/devicetree-org/dt-schema/";
