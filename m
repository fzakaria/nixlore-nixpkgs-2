From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.coinmetrics-api-client: 2022.8.29.6 -> 2022.9.22.15
Date: Fri, 23 Sep 2022 02:23:17 +0000
Message-ID: <192541.patch.2aaefa64ecb0@nixpkgs.nixlore.dev>
In-Reply-To: <192541@nixpkgs.nixlore.dev>
References: <192541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192541/commits/2aaefa64ecb093a850b3788eb29ffdf4cba194e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coinmetrics-api-client/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
index 5192ef131f5a..11b3f859d0a2 100644
--- a/pkgs/development/python-modules/coinmetrics-api-client/default.nix
+++ b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
@@ -4,13 +4,13 @@
 
 buildPythonPackage rec {
   pname = "coinmetrics-api-client";
-  version = "2022.8.29.6";
+  version = "2022.9.22.15";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EPPRKOdFbLLYw0K5C4nojR8GueekoFW7xIlwKeSV1EY=";
+    hash = "sha256-37tuZDsGQAmbWSEGc7rjrXtCoSxuBN3MDMmjWHr0eS4=";
   };
 
   nativeBuildInputs = [ poetry-core ];
