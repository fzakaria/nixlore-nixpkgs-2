From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.islpy: 2022.2 -> 2022.2.1
Date: Thu, 21 Jul 2022 00:28:23 +0000
Message-ID: <182285.patch.a1b16f99f8b0@nixpkgs.nixlore.dev>
In-Reply-To: <182285@nixpkgs.nixlore.dev>
References: <182285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182285/commits/a1b16f99f8b0a6caca6a05c91475bd6c6aab7ce8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/islpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index 41383a8f94bc..9138a8328805 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "islpy";
-  version = "2022.2";
+  version = "2022.2.1";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-a6fnFBt//yrkQkLoVBnxr7OkJTG7PJalz/CF7lhxVA8=";
+    sha256 = "sha256-Xq4tuAQ0kQ6P/iR26pGCuj+PUcJ0rJTHa6LavyUVBhw=";
   };
 
   postConfigure = ''
