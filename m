From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python39Packages.numpyro: remove whitespace
Date: Thu, 26 May 2022 12:03:25 +0000
Message-ID: <174720.patch.2675b0e23de1@nixpkgs.nixlore.dev>
In-Reply-To: <174720@nixpkgs.nixlore.dev>
References: <174720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174720/commits/2675b0e23de175d523e94cfcb765d36e6dab2cdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpyro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index addaac34fd8c..d9a1273c33e9 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     "test_hpdi"
     "test_kl_univariate"
     "test_mean_var"
-    # Tests want to download data 
+    # Tests want to download data
     "data_load"
     "test_jsb_chorales"
   ];
