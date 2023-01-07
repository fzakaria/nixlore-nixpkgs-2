From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.sphinx-thebe: add format attribute
Date: Sat, 07 Jan 2023 07:43:12 +0000
Message-ID: <209425.patch.64d2fe564a77@nixpkgs.nixlore.dev>
In-Reply-To: <209425@nixpkgs.nixlore.dev>
References: <209425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209425/commits/64d2fe564a77be9428df4aa9da9a075a58d1a719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-thebe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/sphinx-thebe/default.nix b/pkgs/development/python-modules/sphinx-thebe/default.nix
index 203062ba532c..d031faa90c2a 100644
--- a/pkgs/development/python-modules/sphinx-thebe/default.nix
+++ b/pkgs/development/python-modules/sphinx-thebe/default.nix
@@ -8,6 +8,7 @@
 buildPythonPackage rec {
   pname = "sphinx-thebe";
   version = "0.2.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
