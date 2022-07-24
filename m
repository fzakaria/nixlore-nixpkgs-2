From: "meowmeow" <meowmeowcat1211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pipx: 1.0.0 -> 1.1.0
Date: Sun, 24 Jul 2022 11:30:33 +0000
Message-ID: <182688.patch.117a37a7174e@nixpkgs.nixlore.dev>
In-Reply-To: <182688@nixpkgs.nixlore.dev>
References: <182688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182688/commits/117a37a7174e76db70194ad484eddacdd6a82c48
X-GitHub-Login: dukecat0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 3f461b15a3f2..d7cf476f3bd9 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -11,16 +11,16 @@
 
 buildPythonPackage rec {
   pname = "pipx";
-  version = "1.0.0";
+  version = "1.1.0";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   # no tests in the pypi tarball, so we directly fetch from github
   src = fetchFromGitHub {
     owner = "pipxproject";
     repo = pname;
     rev = version;
-    sha256 = "1sgfrlhci2m83k436dfwfmqjpb8hij6yypm03pm3n8drmr2aaa4s";
+    sha256 = "1006xvxfkm8h0mp28zr07424c03kp5i0vbvagj6q48h7x1a8mhp9";
   };
 
   propagatedBuildInputs = [
