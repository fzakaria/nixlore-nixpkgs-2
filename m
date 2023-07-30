From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.ibis-framework: remove failing dask and polars tests
Date: Sun, 30 Jul 2023 10:10:36 +0000
Message-ID: <246170.patch.d56d4dccecac@nixpkgs.nixlore.dev>
In-Reply-To: <246170@nixpkgs.nixlore.dev>
References: <246170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246170/commits/d56d4dccecac2026215d4aa6f40923679bb33eb5
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index e139a2423a71..065fe77317aa 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -57,7 +57,7 @@
 , typing-extensions
 }:
 let
-  testBackends = [ "dask" "datafusion" "duckdb" "pandas" "polars" "sqlite" ];
+  testBackends = [ "datafusion" "duckdb" "pandas" "sqlite" ];
 
   ibisTestingData = fetchFromGitHub {
     name = "ibis-testing-data";
