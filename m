From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.posix_ipc: 1.1.0 -> 1.1.1
Date: Sun, 08 Jan 2023 06:08:06 +0000
Message-ID: <209631.patch.faf469285661@nixpkgs.nixlore.dev>
In-Reply-To: <209631@nixpkgs.nixlore.dev>
References: <209631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209631/commits/faf469285661bd63a1285eec2fdd7c0192235d53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posix_ipc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/posix_ipc/default.nix b/pkgs/development/python-modules/posix_ipc/default.nix
index 9506e4fca4fc..68e6f743ffc4 100644
--- a/pkgs/development/python-modules/posix_ipc/default.nix
+++ b/pkgs/development/python-modules/posix_ipc/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "posix_ipc";
-  version = "1.1.0";
+  version = "1.1.1";
   format = "setuptools";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-+GoVsys4Vzx44wXr2RANgZij2frMA/+v457cNYM3OOM=";
+    sha256 = "sha256-4kVroM+y7luhQSFFDo2CWzxKFGH8oHYSIKq2bUERy7c=";
   };
 
   pythonImportsCheckHook = [ "posix_ipc" ];
