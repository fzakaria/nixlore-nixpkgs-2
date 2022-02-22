From: "Berk Ozkutuk" <ozkutuk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: Add ozkutuk
Date: Tue, 22 Feb 2022 19:47:14 +0000
Message-ID: <161418.patch.c995349365e8@nixpkgs.nixlore.dev>
In-Reply-To: <161418@nixpkgs.nixlore.dev>
References: <161418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161418/commits/c995349365e82fcf8510a97d9847b9136e92cf49
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 6 ++++++
 pkgs/development/python-modules/videocr/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f70ea32e02c2..5e20969554d5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9253,6 +9253,12 @@
     githubId = 15930073;
     name = "Moritz Scheuren";
   };
+  ozkutuk = {
+    email = "ozkutuk@protonmail.com";
+    github = "ozkutuk";
+    githubId = 5948762;
+    name = "Berk Özkütük";
+  };
   pablovsky = {
     email = "dealberapablo07@gmail.com";
     github = "pablo1107";
diff --git a/pkgs/development/python-modules/videocr/default.nix b/pkgs/development/python-modules/videocr/default.nix
index 020f582d0e4b..a6ac156b7063 100644
--- a/pkgs/development/python-modules/videocr/default.nix
+++ b/pkgs/development/python-modules/videocr/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage rec {
     description = "Extract hardcoded subtitles from videos using machine learning";
     homepage = "https://github.com/apm1467/videocr";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ ozkutuk ];
   };
 }
