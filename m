From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texstudio: 4.5.2 -> 4.6.2
Date: Mon, 31 Jul 2023 10:05:25 +0000
Message-ID: <246328.patch.f66a17427221@nixpkgs.nixlore.dev>
In-Reply-To: <246328@nixpkgs.nixlore.dev>
References: <246328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246328/commits/f66a17427221bbbb76bdd5ef8011030341c4a457
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://texstudio-org.github.io/CHANGELOG.html#texstudio-4-6-2
https://texstudio-org.github.io/CHANGELOG.html#texstudio-4-6-1
https://texstudio-org.github.io/CHANGELOG.html#texstudio-4-6-0
---
 pkgs/applications/editors/texstudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index 35b06fde1f2c..bdb96271ef6b 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -3,13 +3,13 @@
 
 mkDerivation rec {
   pname = "texstudio";
-  version = "4.5.2";
+  version = "4.6.2";
 
   src = fetchFromGitHub {
     owner = "${pname}-org";
     repo = pname;
     rev = version;
-    hash = "sha256-L+q4+k4XWywnxIvhfXPCBeCqnGj4E9BhAmgcAZhm7S8=";
+    hash = "sha256-2bvKB/8HcZoTk2J6FQXXJREqGp6EZ95C2Aqcx9o/eho=";
   };
 
   nativeBuildInputs = [ cmake wrapQtAppsHook pkg-config ];
