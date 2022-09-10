From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fava: 1.22.2 -> 1.22.3
Date: Sat, 10 Sep 2022 13:16:15 +0000
Message-ID: <190678.patch.376b55df244c@nixpkgs.nixlore.dev>
In-Reply-To: <190678@nixpkgs.nixlore.dev>
References: <190678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190678/commits/376b55df244cec58a841eaf5a320de0c2c4d1409
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-2589.
https://github.com/beancount/fava/compare/v1.22.2...v1.22.3

(cherry picked from commit 06e4f6fd65963d96bd8078026a793173d4bd615d)
---
 pkgs/applications/office/fava/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 27281b5d5264..10cd1e998504 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -2,12 +2,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fava";
-  version = "1.22.2";
+  version = "1.22.3";
   format = "pyproject";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Oarh0a0q+PYFojsYmdX763vFRSQhtm09z4ruSxXDpSA=";
+    sha256 = "sha256-e8/VOn0WmrUO69x/4hKGtgKuj11U1Qv7OUhfOL/p5Ds=";
   };
 
   nativeBuildInputs = with python3.pkgs; [ setuptools-scm ];
