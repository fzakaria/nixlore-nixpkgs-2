From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove useless `owner` attribute.
Date: Fri, 15 Oct 2021 09:45:23 +0000
Message-ID: <141740.patch.536c98518720@nixpkgs.nixlore.dev>
In-Reply-To: <141740@nixpkgs.nixlore.dev>
References: <141740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141740/commits/536c9851872081e2dac4c0477cfbe851b72379c4
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/alectryon/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/alectryon/default.nix b/pkgs/development/python-modules/alectryon/default.nix
index d4c05f52ad1a..08fcd9f9651f 100644
--- a/pkgs/development/python-modules/alectryon/default.nix
+++ b/pkgs/development/python-modules/alectryon/default.nix
@@ -3,7 +3,6 @@
 
 buildPythonPackage rec {
   pname = "alectryon";
-  owner = "cpitclaudel";
   version = "1.4.0";
 
   src = fetchPypi {
