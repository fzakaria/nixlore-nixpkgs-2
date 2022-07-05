From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-common: 1.1.0 -> 1.2.1
Date: Tue, 05 Jul 2022 17:21:23 +0000
Message-ID: <180259.patch.dc4b931cdb97@nixpkgs.nixlore.dev>
In-Reply-To: <180259@nixpkgs.nixlore.dev>
References: <180259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180259/commits/dc4b931cdb97e8c6fe2cd710f220799200b24cf5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <me@sumnerevans.com>
(cherry picked from commit 5139952befe5f8f90b88e69f8dd3fe4592d758ac)
---
 pkgs/development/python-modules/matrix-common/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matrix-common/default.nix b/pkgs/development/python-modules/matrix-common/default.nix
index b1dd247987cf..324b3a2df06c 100644
--- a/pkgs/development/python-modules/matrix-common/default.nix
+++ b/pkgs/development/python-modules/matrix-common/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "matrix_common";
-  version = "1.1.0";
+  version = "1.2.1";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-qCOHSK/Cs3B5gYNn/tUVbzVXcbB8j/ChdZNPR+D/MnY=";
+    sha256 = "sha256-qZ3PAqa9lbJKWmGzVIiKKskr8rS4OccnuN2dos36OFM=";
   };
 
   propagatedBuildInputs = [ attrs ];
