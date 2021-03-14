From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.bitarray: 1.7.0 -> 1.7.1
Date: Sun, 14 Mar 2021 22:22:34 +0000
Message-ID: <116356.patch.4c0404ea1731@nixpkgs.nixlore.dev>
In-Reply-To: <116356@nixpkgs.nixlore.dev>
References: <116356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116356/commits/4c0404ea17314c82a6420f7cf4d9d1c9c658a1d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitarray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitarray/default.nix b/pkgs/development/python-modules/bitarray/default.nix
index 53633b041f7e..b287e7be98e8 100644
--- a/pkgs/development/python-modules/bitarray/default.nix
+++ b/pkgs/development/python-modules/bitarray/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "bitarray";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e31b472ac92e04ea943723cf781ec168e15049d91a3052203defb81652d2b086";
+    sha256 = "e4de977d708b7024760266d827b8285e4405dce4293f25508c4556970139018a";
   };
 
   pythonImportsCheck = [ "bitarray" ];
