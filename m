From: "Alex Biehl" <alex.biehl@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add alexbiehl as maintainer
Date: Thu, 28 May 2020 10:41:02 +0000
Message-ID: <89099.patch.6200d2f8b235@nixpkgs.nixlore.dev>
In-Reply-To: <89099@nixpkgs.nixlore.dev>
References: <89099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89099/commits/6200d2f8b235bbc2adb9db45e54cae02a407a87e
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 pkgs/development/python-modules/skein/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3a8c5e5a76b4..162441b23f17 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -313,6 +313,12 @@
     githubId = 2387841;
     name = "Alexander Bakker";
   };
+  alexbiehl = {
+    email = "alexbiehl@gmail.com";
+    github = "alexbiehl";
+    githubId = 1876617;
+    name = "Alex Biehl";
+  };
   alexchapman = {
     email = "alex@farfromthere.net";
     github = "AJChapman";
diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
index 82e4ba63ba68..92de47e78847 100644
--- a/pkgs/development/python-modules/skein/default.nix
+++ b/pkgs/development/python-modules/skein/default.nix
@@ -96,6 +96,7 @@ buildPythonPackage rec {
     homepage = "https://jcristharif.com/skein";
     description = "A tool and library for easily deploying applications on Apache YARN";
     license = licenses.bsd3;
+    maintainers = with maintainers; [ alexbiehl ];
   };
 
 }
