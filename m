From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.bayesian-optimization: remove whitespace
Date: Tue, 12 Jul 2022 10:45:47 +0000
Message-ID: <181205.patch.4cfd241b1cb7@nixpkgs.nixlore.dev>
In-Reply-To: <181205@nixpkgs.nixlore.dev>
References: <181205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181205/commits/4cfd241b1cb744f99d6ef4c5f08c2741116e4154
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bayesian-optimization/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index 55e1d65a4262..03ac94ad6044 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     # https://github.com/fmfn/BayesianOptimization/issues/243
     "test_suggest_with_one_observation"
   ];
-  
+
   pythonImportsCheck = [ "bayes_opt" ];
 
   meta = with lib; {
