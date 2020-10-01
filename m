From: "Zeke Stephens" <zekestephens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add myself as a maintainer
Date: Thu, 01 Oct 2020 03:21:25 +0000
Message-ID: <99219.patch.2956f4ecc2bf@nixpkgs.nixlore.dev>
In-Reply-To: <99219@nixpkgs.nixlore.dev>
References: <99219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99219/commits/2956f4ecc2bf1ec0555333c2fe95eaa0e446c492
X-GitHub-Login: zekestephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 6 ++++++
 pkgs/development/python-modules/py-sonic/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33e34fbab333..e06e2d31d74d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9716,4 +9716,10 @@
       fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696";
     }];
   };
+  wenngle = {
+    name = "Zeke Stephens";
+    email = "zekestephens@gmail.com";
+    github = "wenngle";
+    githubId = 63376671;
+  };
 }
diff --git a/pkgs/development/python-modules/py-sonic/default.nix b/pkgs/development/python-modules/py-sonic/default.nix
index 324d6027bc61..ebaf5f7f64f6 100644
--- a/pkgs/development/python-modules/py-sonic/default.nix
+++ b/pkgs/development/python-modules/py-sonic/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/crustymonkey/py-sonic";
     description = "A python wrapper library for the Subsonic REST API";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ wenngle ];
   };
 }
