From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.odp-amsterdam: update meta
Date: Fri, 20 Jan 2023 10:57:07 +0000
Message-ID: <211756.patch.48cff6766280@nixpkgs.nixlore.dev>
In-Reply-To: <211756@nixpkgs.nixlore.dev>
References: <211756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211756/commits/48cff6766280f9e07c043c2b8a38173bf8e0d3c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odp-amsterdam/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/odp-amsterdam/default.nix b/pkgs/development/python-modules/odp-amsterdam/default.nix
index d5fd4c2de3ea..67de7000a3bd 100644
--- a/pkgs/development/python-modules/odp-amsterdam/default.nix
+++ b/pkgs/development/python-modules/odp-amsterdam/default.nix
@@ -50,7 +50,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python client for getting garage occupancy in Amsterdam";
-    homepage = "https://github.com/klaasnicolaas/python-garages-amsterdam";
+    homepage = "https://github.com/klaasnicolaas/python-odp-amsterdam";
+    changelog = "https://github.com/klaasnicolaas/python-odp-amsterdam/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
