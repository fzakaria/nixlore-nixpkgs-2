From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.quart: 0.18.3 -> 0.18.4
Date: Mon, 10 Apr 2023 01:05:43 +0000
Message-ID: <225526.patch.44b12c38a239@nixpkgs.nixlore.dev>
In-Reply-To: <225526@nixpkgs.nixlore.dev>
References: <225526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225526/commits/44b12c38a239077b0f6a31ebbe345ed0b4e5bfbd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pallets/quart/blob/refs/tags/0.18.4/CHANGES.rst
---
 pkgs/development/python-modules/quart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
index a3212e3efc2c..932d972eef76 100644
--- a/pkgs/development/python-modules/quart/default.nix
+++ b/pkgs/development/python-modules/quart/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "quart";
-  version = "0.18.3";
+  version = "0.18.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "quart";
     rev = "refs/tags/${version}";
-    hash = "sha256-aQM8kEhienBG+/zQQ8C/DKiDIMF3l9rq8HSAvg7wvLM=";
+    hash = "sha256-iT/pePUtH1hwNIOG8Y/YbqCVseNXVOKC0nrXfB2RTlQ=";
   };
 
   nativeBuildInputs = [
