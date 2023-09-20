From: "rhododendrox" <rhododendrox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimiv-qt: 0.8.0 -> 0.9.0
Date: Wed, 20 Sep 2023 04:36:54 +0000
Message-ID: <256232.patch.86e0717fc672@nixpkgs.nixlore.dev>
In-Reply-To: <256232@nixpkgs.nixlore.dev>
References: <256232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256232/commits/86e0717fc672bc9d5c1e0effb563d386c78481ca
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6635d9b938a671b792770c2fe6f71d958011dd13)
---
 pkgs/applications/graphics/vimiv-qt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
index 1b0b2a1516f0..f85a4f150b92 100644
--- a/pkgs/applications/graphics/vimiv-qt/default.nix
+++ b/pkgs/applications/graphics/vimiv-qt/default.nix
@@ -7,13 +7,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "vimiv-qt";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "karlch";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1pj3gak7nxkw9r9m71zsfvcaq8dk9crbk5rz4n7pravxkl5hs2bg";
+    sha256 = "sha256-28sk5qDVmrgXYX2wm5G8zv564vG6GwxNp+gjrFHCRfU=";
   };
 
   nativeBuildInputs = [ installShellFiles qt5.wrapQtAppsHook python3.pkgs.setuptools ];
