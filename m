From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldapmonitor: 1.3 -> 1.4
Date: Sat, 14 Jan 2023 10:54:11 +0000
Message-ID: <210679.patch.00d4a97aecca@nixpkgs.nixlore.dev>
In-Reply-To: <210679@nixpkgs.nixlore.dev>
References: <210679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210679/commits/00d4a97aecca4a7ce65cd35f4d9e42c8bd25ee4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ldapmonitor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ldapmonitor/default.nix b/pkgs/tools/security/ldapmonitor/default.nix
index 410aa4ca87ed..55c314c52c33 100644
--- a/pkgs/tools/security/ldapmonitor/default.nix
+++ b/pkgs/tools/security/ldapmonitor/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ldapmonitor";
-  version = "1.3";
+  version = "1.4";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "p0dalirius";
     repo = pname;
-    rev = version;
-    hash = "sha256-lwTXvrnOVodCUQtR8FmCXiPuZ1Wx1ySfDKghpLXNuI4=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-BmTj/6dOUYfia6wO4nvkEW01MIC9TuBk4kYAsVHMsWY=";
   };
 
   sourceRoot = "${src.name}/python";
