From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.optuna: mark as broken.
Date: Sun, 10 Jan 2021 21:03:48 +0000
Message-ID: <108977.patch.c0450301b49a@nixpkgs.nixlore.dev>
In-Reply-To: <108977@nixpkgs.nixlore.dev>
References: <108977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108977/commits/c0450301b49a9cf3068212d7c758bea8542373b4
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't compile. It's also very out-of-date (over a year old), and
has been broken by various library upgrades as well.
---
 pkgs/development/python-modules/optuna/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 64ed54cafbe2..aa61b18291d6 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -84,6 +84,7 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
+    broken = true;  # Dashboard broken, other build failures.
     description = "A hyperparameter optimization framework";
     homepage = "https://optuna.org/";
     license = licenses.mit;
