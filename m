From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.dnachisel: add changelog to meta
Date: Sun, 11 Jun 2023 12:56:57 +0000
Message-ID: <237192.patch.f09bde4cd04e@nixpkgs.nixlore.dev>
In-Reply-To: <237192@nixpkgs.nixlore.dev>
References: <237192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237192/commits/f09bde4cd04ea035b199537b28ccc72985693cde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnachisel/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dnachisel/default.nix b/pkgs/development/python-modules/dnachisel/default.nix
index 4a6369855448..697051337b84 100644
--- a/pkgs/development/python-modules/dnachisel/default.nix
+++ b/pkgs/development/python-modules/dnachisel/default.nix
@@ -50,12 +50,16 @@ buildPythonPackage rec {
     "test_avoid_phage_blast_matches"
     "test_avoid_matches_with_list"
     "test_avoid_matches_with_phage"
-   ];
-  pythonImportsCheck = [ "dnachisel" ];
+  ];
+
+  pythonImportsCheck = [
+    "dnachisel"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/Edinburgh-Genome-Foundry/DnaChisel";
     description = "Optimize DNA sequences under constraints";
+    changelog = "https://github.com/Edinburgh-Genome-Foundry/DnaChisel/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ prusnak ];
   };
