From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.datclasses-json: 0.5.2 -> 0.5.3
Date: Wed, 05 May 2021 17:49:32 +0000
Message-ID: <121821.patch.0d0f3f67e821@nixpkgs.nixlore.dev>
In-Reply-To: <121821@nixpkgs.nixlore.dev>
References: <121821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121821/commits/0d0f3f67e821942c423b5848d5cbaded21fe9abd
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataclasses-json/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dataclasses-json/default.nix b/pkgs/development/python-modules/dataclasses-json/default.nix
index 36430a29ef0f..2a620b817a2b 100644
--- a/pkgs/development/python-modules/dataclasses-json/default.nix
+++ b/pkgs/development/python-modules/dataclasses-json/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "dataclasses-json";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "56ec931959ede74b5dedf65cf20772e6a79764d20c404794cce0111c88c085ff";
+    sha256 = "sha256-/hfak0z8TseS6+fpowNDTs9PX42KdwWs+758y9NL8a4=";
   };
 
   propagatedBuildInputs = [
