From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ofxtools: 0.8.20 -> 0.9.5
Date: Fri, 06 Jan 2023 17:00:02 +0000
Message-ID: <209340.patch.066a0dcc5ed3@nixpkgs.nixlore.dev>
In-Reply-To: <209340@nixpkgs.nixlore.dev>
References: <209340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209340/commits/066a0dcc5ed35114795f943e2f05167fad0c6d2e
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ofxtools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ofxtools/default.nix b/pkgs/development/python-modules/ofxtools/default.nix
index 0f0dfb057695..f16924b5ac61 100644
--- a/pkgs/development/python-modules/ofxtools/default.nix
+++ b/pkgs/development/python-modules/ofxtools/default.nix
@@ -7,16 +7,16 @@
 
 buildPythonPackage rec {
   pname = "ofxtools";
-  version = "0.8.20";
+  version = "0.9.5";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   # PyPI distribution does not include tests
   src = fetchFromGitHub {
     owner = "csingley";
     repo = pname;
     rev = version;
-    sha256 = "1s3fhhmj1acnmqglh39003db0bi451m4hcrkcpyrkqf5m32lslz8";
+    sha256 = "sha256-NsImnD+erhpakQnl1neuHfSKiV6ipNBMPGKMDM0gwWc=";
   };
 
   checkInputs = [ nose ];
