From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.coinmetrics-api-client: 2022.9.22.15 -> 2022.11.14.16
Date: Tue, 27 Dec 2022 07:49:11 +0000
Message-ID: <207929.patch.429430865710@nixpkgs.nixlore.dev>
In-Reply-To: <207929@nixpkgs.nixlore.dev>
References: <207929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207929/commits/42943086571097d24157ae7424009225564a412c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coinmetrics-api-client/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
index 11b3f859d0a2..babe6614fcb7 100644
--- a/pkgs/development/python-modules/coinmetrics-api-client/default.nix
+++ b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
@@ -4,13 +4,13 @@
 
 buildPythonPackage rec {
   pname = "coinmetrics-api-client";
-  version = "2022.9.22.15";
+  version = "2022.11.14.16";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-37tuZDsGQAmbWSEGc7rjrXtCoSxuBN3MDMmjWHr0eS4=";
+    hash = "sha256-2x8S9Jj/1bBnhXS/x0lQ8YUQkCvfpgGcDSQU2dGbAn0=";
   };
 
   nativeBuildInputs = [ poetry-core ];
