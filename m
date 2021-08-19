From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.jax: remove meta.description period
Date: Thu, 19 Aug 2021 22:24:45 +0000
Message-ID: <134894.patch.6f44416cf265@nixpkgs.nixlore.dev>
In-Reply-To: <134894@nixpkgs.nixlore.dev>
References: <134894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894/commits/6f44416cf2655b87378d3752eda00dfccb39dea6
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index edf18bbe2ed0..f0b4d6e26324 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "-W ignore::DeprecationWarning" "tests/" ];
 
   meta = with lib; {
-    description = "Differentiate, compile, and transform Numpy code.";
+    description = "Differentiate, compile, and transform Numpy code";
     homepage    = "https://github.com/google/jax";
     license     = licenses.asl20;
     maintainers = with maintainers; [ samuela ];
