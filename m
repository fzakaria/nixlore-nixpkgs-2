From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.bayesian-optimization: format
Date: Sat, 20 May 2023 10:53:06 +0000
Message-ID: <232994.patch.64b0112629b4@nixpkgs.nixlore.dev>
In-Reply-To: <232994@nixpkgs.nixlore.dev>
References: <232994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232994/commits/64b0112629b4a2ba23931515ccea81cca7548b7c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set "format = setuptools"
- add changelog to meta
---
 .../python-modules/bayesian-optimization/default.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index dd320b024962..c7e1ae86752a 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -12,6 +12,8 @@
 buildPythonPackage rec {
   pname = "bayesian-optimization";
   version = "1.4.3";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -37,6 +39,7 @@ buildPythonPackage rec {
       A Python implementation of global optimization with gaussian processes
     '';
     homepage = "https://github.com/bayesian-optimization/BayesianOptimization";
+    changelog = "https://github.com/bayesian-optimization/BayesianOptimization/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = [ maintainers.juliendehos ];
   };
