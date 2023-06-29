From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-optimize: mark broken
Date: Thu, 29 Jun 2023 10:40:52 +0000
Message-ID: <240515.patch.b805d74fd4c5@nixpkgs.nixlore.dev>
In-Reply-To: <240515@nixpkgs.nixlore.dev>
References: <240515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240515/commits/b805d74fd4c56695c5b31eebff39f261a98ca362
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library has not been updated since Oct 12, 2021 and has not kept up with numpy updates.

(cherry picked from commit 172f721a57b5235b828d1f4cfee546ce3ecc7627)
---
 pkgs/development/python-modules/scikit-optimize/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
index 91eb003987f7..9288ea3f55d6 100644
--- a/pkgs/development/python-modules/scikit-optimize/default.nix
+++ b/pkgs/development/python-modules/scikit-optimize/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     homepage = "https://scikit-optimize.github.io/";
     license = licenses.bsd3;
     maintainers = [ maintainers.costrouc ];
+    broken = true; # It will fix by https://github.com/scikit-optimize/scikit-optimize/pull/1123
   };
 }
