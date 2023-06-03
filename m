From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlflow: add CVE-2023-30172 to knownVulnerabilities
Date: Sat, 03 Jun 2023 21:07:22 +0000
Message-ID: <235832.patch.28e4e22e5e93@nixpkgs.nixlore.dev>
In-Reply-To: <235832@nixpkgs.nixlore.dev>
References: <235832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235832/commits/28e4e22e5e9368ccb09ec8e1a2644ac910b934e7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlflow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 1311e02434e4..22712ad89c8b 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -86,6 +86,7 @@ buildPythonPackage rec {
     knownVulnerabilities = [
       "CVE-2023-1176"
       "CVE-2023-1177"
+      "CVE-2023-30172"
     ];
   };
 }
