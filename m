From: "khaser" <a-horohorin@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.lime: use scikit-learn instead of scikit-learn-extra
Date: Thu, 15 Jun 2023 20:15:57 +0000
Message-ID: <237973.patch.5ea101d47bf6@nixpkgs.nixlore.dev>
In-Reply-To: <237973@nixpkgs.nixlore.dev>
References: <237973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237973/commits/5ea101d47bf6aa1a3acc47362f78b7c1e3ddd22f
X-GitHub-Login: khaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lime/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
index 439d6de3096c..bb5ce2b4fcc5 100644
--- a/pkgs/development/python-modules/lime/default.nix
+++ b/pkgs/development/python-modules/lime/default.nix
@@ -2,7 +2,12 @@
 , fetchPypi
 , buildPythonPackage
 
-, matplotlib, numpy, scipy, tqdm, scikit-learn-extra, scikit-image
+, matplotlib
+, numpy
+, scipy
+, tqdm
+, scikit-learn
+, scikit-image
 
 , pytestCheckHook
 , pythonOlder
@@ -25,7 +30,7 @@ buildPythonPackage rec {
     numpy
     scipy
     tqdm
-    scikit-learn-extra
+    scikit-learn
     scikit-image
   ];
 
