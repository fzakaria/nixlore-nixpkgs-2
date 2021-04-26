From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.popplet-qt5: update project URL
Date: Mon, 26 Apr 2021 22:42:09 +0000
Message-ID: <120798.patch.24e6fbf4416d@nixpkgs.nixlore.dev>
In-Reply-To: <120798@nixpkgs.nixlore.dev>
References: <120798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120798/commits/24e6fbf4416d4e20cbc1e45bbbffca28f4d1d964
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/poppler-qt5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/poppler-qt5/default.nix b/pkgs/development/python-modules/poppler-qt5/default.nix
index b15bd3cb8ad1..94d86f7b7133 100644
--- a/pkgs/development/python-modules/poppler-qt5/default.nix
+++ b/pkgs/development/python-modules/poppler-qt5/default.nix
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   dontWrapQtApps = true;
 
   meta = with lib; {
-    homepage = "https://github.com/wbsoft/python-poppler-qt5";
+    homepage = "https://github.com/frescobaldi/python-poppler-qt5";
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ eduardosm ];
   };
