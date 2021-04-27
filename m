From: "French-isotope" <83166352+French-isotope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Correcting trailing whitespace on default.nix
Date: Tue, 27 Apr 2021 14:04:14 +0000
Message-ID: <120871.patch.cc448f6a0ce6@nixpkgs.nixlore.dev>
In-Reply-To: <120871@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871/commits/cc448f6a0ce6b89286e98a2e024734a77cf4a9c8
X-GitHub-Login: French-isotope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fbtftp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fbtftp/default.nix b/pkgs/development/python-modules/fbtftp/default.nix
index 67c961595c62..39a159251455 100644
--- a/pkgs/development/python-modules/fbtftp/default.nix
+++ b/pkgs/development/python-modules/fbtftp/default.nix
@@ -2,14 +2,14 @@
 buildPythonPackage rec {
   pname = "fbtftp";
   version = "0.4";
-  
+
   doCheck = false;
-  
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "0qbfwk2qbbv8z0mf3hyykkp32lisv7g64w26ki7rf8nifj2lgnn6";
   };
-  
+
   meta = {
     description = "Facebook's implementation of a dynamic TFTP server framework";
     homepage = "https://github.com/facebook/fbtftp";
