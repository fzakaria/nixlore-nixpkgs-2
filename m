From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ipdb: 0.13.11 -> 0.13.13
Date: Sun, 07 May 2023 12:30:40 +0000
Message-ID: <230510.patch.5b5ca13d8b17@nixpkgs.nixlore.dev>
In-Reply-To: <230510@nixpkgs.nixlore.dev>
References: <230510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230510/commits/5b5ca13d8b17aa4aef3e9d571e57d45a5af60bf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipdb/default.nix b/pkgs/development/python-modules/ipdb/default.nix
index 0677e51ff42a..7bd161a5ae32 100644
--- a/pkgs/development/python-modules/ipdb/default.nix
+++ b/pkgs/development/python-modules/ipdb/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "ipdb";
-  version = "0.13.11";
+  version = "0.13.13";
   format = "pyproject";
 
   disabled = isPyPy;  # setupterm: could not find terminfo database
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wjtnNvAf1Fhswuy+vfeaXrRUeWhT4c2PLtO3uR1KPpM=";
+    hash = "sha256-46xgGO8FEm1EKvaAqthjAG7BnQIpBWGsiLixwLDPxyY=";
   };
 
   nativeBuildInputs = [
