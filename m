From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytado: 0.2.7 -> 0.11.0
Date: Mon, 22 Nov 2021 16:34:20 +0000
Message-ID: <147018.patch.ff0b34015da7@nixpkgs.nixlore.dev>
In-Reply-To: <147018@nixpkgs.nixlore.dev>
References: <147018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147018/commits/ff0b34015da77756ca5e6de136dee223d5872fe9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytado/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytado/default.nix b/pkgs/development/python-modules/pytado/default.nix
index a54c89f348dd..029c73c1812c 100644
--- a/pkgs/development/python-modules/pytado/default.nix
+++ b/pkgs/development/python-modules/pytado/default.nix
@@ -2,7 +2,7 @@
 
 buildPythonPackage rec {
   pname = "PyTado";
-  version = "0.2.7";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "wmalgadey";
