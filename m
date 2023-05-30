From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.hdfs: remove obsolete comment
Date: Tue, 30 May 2023 22:15:51 +0000
Message-ID: <235074.patch.0070fb7ed899@nixpkgs.nixlore.dev>
In-Reply-To: <235074@nixpkgs.nixlore.dev>
References: <235074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235074/commits/0070fb7ed8990ec20f4bec6cb4b613d4a62cc72d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdfs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
index c00bd18640b6..2b68f9274e17 100644
--- a/pkgs/development/python-modules/hdfs/default.nix
+++ b/pkgs/development/python-modules/hdfs/default.nix
@@ -11,7 +11,6 @@
 
 buildPythonPackage rec {
   pname = "hdfs";
-  # See https://github.com/mtth/hdfs/issues/176.
   version = "2.5.8";
 
   src = fetchFromGitHub {
