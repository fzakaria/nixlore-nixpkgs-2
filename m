From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.scikit-survival: use scikit-learn to fix evaluation
Date: Thu, 12 Aug 2021 02:27:37 +0000
Message-ID: <133576.patch.b90570e6d68f@nixpkgs.nixlore.dev>
In-Reply-To: <133576@nixpkgs.nixlore.dev>
References: <133576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133576/commits/b90570e6d68f574b6fe3f75a60203559b9a0a10a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-survival/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
index 9e9d074e30da..5be6457aa6d4 100644
--- a/pkgs/development/python-modules/scikit-survival/default.nix
+++ b/pkgs/development/python-modules/scikit-survival/default.nix
@@ -8,7 +8,7 @@
 , numpy
 , osqp
 , pandas
-, scikitlearn
+, scikit-learn
 , scipy
 , pytestCheckHook
 }:
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     numpy
     osqp
     pandas
-    scikitlearn
+    scikit-learn
     scipy
   ];
 
