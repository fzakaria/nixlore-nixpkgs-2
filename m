From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.jsonrpclib-pelix: 0.4.2 -> 0.4.3
Date: Mon, 27 Sep 2021 05:17:20 +0000
Message-ID: <139595.patch.1179e3df6458@nixpkgs.nixlore.dev>
In-Reply-To: <139595@nixpkgs.nixlore.dev>
References: <139595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139595/commits/1179e3df6458f8ea92f9d1cf6afca78aa2ef5da8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpclib-pelix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
index 570fb0a1d1a1..819d26223655 100644
--- a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
+++ b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "jsonrpclib-pelix";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "340915c17ebef7451948341542bf4789fc8d8c9fe604e86f00b722b6074a89f0";
+    sha256 = "768e0a48249fbc6387564bb18ef347fd5db5b6ac74b86d5b1c009855850b14b3";
   };
 
   doCheck = false; # test_suite="tests" in setup.py but no tests in pypi.
