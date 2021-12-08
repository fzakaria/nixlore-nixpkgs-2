From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Changed from buildPythonApplication to buildPythonPackage
Date: Wed, 08 Dec 2021 11:22:58 +0000
Message-ID: <149603.patch.4ec659ea3994@nixpkgs.nixlore.dev>
In-Reply-To: <149603@nixpkgs.nixlore.dev>
References: <149603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149603/commits/4ec659ea39941a1f480251a06b9af45ce56900ee
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nfstream/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
index 6faba75f3c3c..ad0a421efdc2 100644
--- a/pkgs/development/python-modules/nfstream/default.nix
+++ b/pkgs/development/python-modules/nfstream/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchPypi
 , buildPythonPackage
-, buildPythonApplication
 , psutil
 , numpy
 , dpkt
@@ -9,7 +8,7 @@
 , pandas
 }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "nfstream";
   version = "6.3.5";
   format = "wheel";
