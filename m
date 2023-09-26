From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] fix bad merge
Date: Tue, 26 Sep 2023 13:52:47 +0000
Message-ID: <257452.patch.fef9a2a11b64@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452/commits/fef9a2a11b64817ab9fbdf29b8a305e6e11f8304
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duckdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 1332688f414b..e9aac74d835e 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -13,7 +13,7 @@
 }:
 
 buildPythonPackage rec {
-  inherit (duckdb) pname version src;
+  inherit (duckdb) pname version src patches;
   format = "setuptools";
 
   postPatch = ''
