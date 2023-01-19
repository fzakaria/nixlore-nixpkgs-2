From: "firefly-cpp" <iztok@iztok-jr-fister.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.opytimark: fix pname
Date: Thu, 19 Jan 2023 14:49:56 +0000
Message-ID: <211592.patch.a65b2f2f3a9d@nixpkgs.nixlore.dev>
In-Reply-To: <211592@nixpkgs.nixlore.dev>
References: <211592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211592/commits/a65b2f2f3a9d097cc90f68412be9a2e3441045ba
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opytimark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opytimark/default.nix b/pkgs/development/python-modules/opytimark/default.nix
index 059c5555b997..b5587729ca6a 100644
--- a/pkgs/development/python-modules/opytimark/default.nix
+++ b/pkgs/development/python-modules/opytimark/default.nix
@@ -8,7 +8,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "opytimizer";
+  pname = "opytimark";
   version = "1.0.8";
   format = "setuptools";
 
