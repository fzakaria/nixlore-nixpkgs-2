From: "Erik Rodriguez" <erik@rodgz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tidalapi: drop myself (rodrgz) as maintainer
Date: Sun, 03 Sep 2023 23:17:23 +0000
Message-ID: <253197.patch.f195dceceb32@nixpkgs.nixlore.dev>
In-Reply-To: <253197@nixpkgs.nixlore.dev>
References: <253197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253197/commits/f195dceceb3289c98d3903a1b8f8e12981fe39d3
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tidalapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 87e84a43b9163..bf21e0ee59d3e 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     description = "Unofficial Python API for TIDAL music streaming service";
     homepage = "https://github.com/tamland/python-tidal";
     license = licenses.gpl3;
-    maintainers = [ maintainers.rodrgz ];
+    maintainers = [ ];
   };
 }
