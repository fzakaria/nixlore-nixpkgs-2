From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.strictyaml: add changelog to meta
Date: Thu, 11 May 2023 20:44:13 +0000
Message-ID: <231350.patch.38cc8d78a5e1@nixpkgs.nixlore.dev>
In-Reply-To: <231350@nixpkgs.nixlore.dev>
References: <231350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231350/commits/38cc8d78a5e1a94befcf7d08647409f7bb1782cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strictyaml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/strictyaml/default.nix b/pkgs/development/python-modules/strictyaml/default.nix
index 117fb68148f5..d9d57faf48f4 100644
--- a/pkgs/development/python-modules/strictyaml/default.nix
+++ b/pkgs/development/python-modules/strictyaml/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Strict, typed YAML parser";
     homepage = "https://hitchdev.com/strictyaml/";
+    changelog = "https://hitchdev.com/strictyaml/changelog/";
     license = licenses.mit;
     maintainers = with maintainers; [ jonringer ];
   };
