From: "dawidsowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] persepolis: add setuptools to propagatedBuildInputs
Date: Fri, 26 Jun 2020 22:24:01 +0000
Message-ID: <91639.patch.b2068d36973e@nixpkgs.nixlore.dev>
In-Reply-To: <91639@nixpkgs.nixlore.dev>
References: <91639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91639/commits/b2068d36973eb4c6ea84bb4aa2feecc6ba51455f
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/persepolis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
index 63e2af48c1ea..a9bd2739a8ab 100644
--- a/pkgs/tools/networking/persepolis/default.nix
+++ b/pkgs/tools/networking/persepolis/default.nix
@@ -6,6 +6,7 @@
 , pyqt5
 , requests
 , setproctitle
+, setuptools
 , sound-theme-freedesktop
 , youtube-dl
 }:
@@ -47,6 +48,7 @@ buildPythonApplication rec {
     pyqt5
     requests
     setproctitle
+    setuptools
     sound-theme-freedesktop
     youtube-dl
   ];
