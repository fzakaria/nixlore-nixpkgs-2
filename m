From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fsspec: fix sha256
Date: Wed, 05 Jan 2022 05:37:25 +0000
Message-ID: <153557.patch.78c877daa928@nixpkgs.nixlore.dev>
In-Reply-To: <153557@nixpkgs.nixlore.dev>
References: <153557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153557/commits/78c877daa92878eb770c717f0fd1c93329abe2ae
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fsspec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
index 9d538214c4b4..4eee9fa9fffb 100644
--- a/pkgs/development/python-modules/fsspec/default.nix
+++ b/pkgs/development/python-modules/fsspec/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "intake";
     repo = "filesystem_spec";
     rev = version;
-    sha256 = "sha256-LgrOHBXKs2bEgtgrdHb1OEhOeQ5Rbgr6X5YtgiqiCH0=";
+    sha256 = "sha256-9Fsyf6/IYbJV6IA7cQAiyl83X3DgRZOvJFsaKBSUGKM=";
   };
 
   propagatedBuildInputs = [
