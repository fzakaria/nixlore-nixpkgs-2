From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.jsonschema: add meta.changelog
Date: Thu, 10 Nov 2022 22:50:21 +0000
Message-ID: <200600.patch.c5ec1af9cb36@nixpkgs.nixlore.dev>
In-Reply-To: <200600@nixpkgs.nixlore.dev>
References: <200600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200600/commits/c5ec1af9cb3627b3210731228ebad68ebf26e047
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonschema/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index e10955bef80d..8c0078144ed5 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -61,6 +61,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "An implementation of JSON Schema validation for Python";
     homepage = "https://github.com/python-jsonschema/jsonschema";
+    changelog = "https://github.com/python-jsonschema/jsonschema/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ domenkozar ];
   };
