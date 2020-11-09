From: =?utf-8?q?Guillaume_Ch=C3=A9rel?= <guillaume.cherel@iscpif.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.kaggle: 1.5.6 -> 1.5.9
Date: Mon, 09 Nov 2020 12:06:15 +0000
Message-ID: <103204.patch.90b095a407fa@nixpkgs.nixlore.dev>
In-Reply-To: <103204@nixpkgs.nixlore.dev>
References: <103204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103204/commits/90b095a407fa5522b0126c6d84b90c8a328fca71
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index cccd553a31f3..d7b6538681c7 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -5,6 +5,7 @@
 , python-dateutil
 , python-slugify
 , six
+, slugify
 , requests
 , tqdm
 , urllib3
@@ -12,11 +13,11 @@
 
 buildPythonPackage rec {
   pname = "kaggle";
-  version = "1.5.6";
+  version = "1.5.9";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0f5qrkgklcpgbwncrif7aw4f86dychqplh7k3f4rljwnr9yhjb1w";
+    sha256 = "14rv7qykawnp5f7z0wjzp2if6gznf6q2mvk7qy4vins6nv7ywjj4";
   };
 
   # The version bounds in the setup.py file are unnecessarily restrictive.
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     python-slugify
     requests
     six
+    slugify
     tqdm
     urllib3
   ];
