From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.traits: 6.3.0 -> 6.3.2
Date: Mon, 15 Nov 2021 10:48:00 +0000
Message-ID: <146117.patch.25244353eab7@nixpkgs.nixlore.dev>
In-Reply-To: <146117@nixpkgs.nixlore.dev>
References: <146117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146117/commits/25244353eab7b820a7326d85bf78043db4e01fdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/traits/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
index d0c8f26f8aae..4e93f1369dd3 100644
--- a/pkgs/development/python-modules/traits/default.nix
+++ b/pkgs/development/python-modules/traits/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "traits";
-  version = "6.3.0";
+  version = "6.3.2";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "770241df047feb9e3ed4c26a36c2468a5b754e6082a78eeb737f058bd45344f5";
+    sha256 = "4520ef4a675181f38be4a5bab1b1d5472691597fe2cfe4faf91023e89407e2c6";
   };
 
   propagatedBuildInputs = [ numpy ];
