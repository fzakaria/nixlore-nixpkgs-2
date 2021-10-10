From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-rerunfailures: capitalize meta.description
Date: Sun, 10 Oct 2021 08:16:24 +0000
Message-ID: <141166.patch.8912ddcff2be@nixpkgs.nixlore.dev>
In-Reply-To: <141166@nixpkgs.nixlore.dev>
References: <141166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141166/commits/8912ddcff2be59467ae2227f75f1bc85006103e4
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to conform to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
---
 .../development/python-modules/pytest-rerunfailures/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-rerunfailures/default.nix b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
index f58b04122b6b..9b16760b23b8 100644
--- a/pkgs/development/python-modules/pytest-rerunfailures/default.nix
+++ b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "pytest plugin to re-run tests to eliminate flaky failures";
+    description = "Pytest plugin to re-run tests to eliminate flaky failures";
     homepage = "https://github.com/pytest-dev/pytest-rerunfailures";
     license = licenses.mpl20;
     maintainers = with maintainers; [ das-g ];
