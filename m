From: "MetaDark" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debugpy: 1.0.0b12 -> 1.0.0rc2
Date: Wed, 12 Aug 2020 04:37:39 +0000
Message-ID: <95237.patch.f38a8bf446b3@nixpkgs.nixlore.dev>
In-Reply-To: <95237@nixpkgs.nixlore.dev>
References: <95237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95237/commits/f38a8bf446b364273e595741ed2a5ad93facf991
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debugpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index 2d11dee64a8b..0735845845a5 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "debugpy";
-  version = "1.0.0b12";
+  version = "1.0.0rc2";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0sz33aq5qldl7kh4qjf5w3d08l9s77ipcj4i9wfklj8f6vf9w1wh";
+    sha256 = "17bmgji0dh3yrg0cw5zqnkkdw7mpxhqkiwx2zx78j362ki14n3xg";
   };
 
   patches = [
