From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.trainer: add missing dependency
Date: Sun, 22 Jan 2023 10:54:39 +0000
Message-ID: <212078.patch.6f2741d27d12@nixpkgs.nixlore.dev>
In-Reply-To: <212078@nixpkgs.nixlore.dev>
References: <212078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212078/commits/6f2741d27d127da77669e26eee84312bf94997ef
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trainer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
index 4a530c1300be..c68eec2c9006 100644
--- a/pkgs/development/python-modules/trainer/default.nix
+++ b/pkgs/development/python-modules/trainer/default.nix
@@ -9,6 +9,7 @@
 , torch-bin
 , tensorboardx
 , protobuf
+, psutil
 
 , pytestCheckHook
 , soundfile
@@ -41,6 +42,7 @@ buildPythonPackage {
     soundfile
     tensorboardx
     protobuf
+    psutil
   ];
 
   # only one test and that requires training data from the internet
