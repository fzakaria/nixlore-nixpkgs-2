From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.imageio: add format
Date: Tue, 02 May 2023 07:18:42 +0000
Message-ID: <229423.patch.f1e8a9e46d9b@nixpkgs.nixlore.dev>
In-Reply-To: <229423@nixpkgs.nixlore.dev>
References: <229423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229423/commits/f1e8a9e46d9bd429797125b0b7d666f449d5539c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imageio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index 0b47ae5ceac9..d919c00e74a6 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -17,6 +17,8 @@
 buildPythonPackage rec {
   pname = "imageio";
   version = "2.28.1";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
