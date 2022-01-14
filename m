From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.weconnect: 0.28.0 -> 0.30.4
Date: Fri, 14 Jan 2022 01:07:30 +0000
Message-ID: <154969.patch.77c812f14f36@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969/commits/77c812f14f368bc44cd7a17c4413ff56e3c17482
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weconnect/default.nix b/pkgs/development/python-modules/weconnect/default.nix
index 6de4dca39489..187fe2253eb9 100644
--- a/pkgs/development/python-modules/weconnect/default.nix
+++ b/pkgs/development/python-modules/weconnect/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "weconnect";
-  version = "0.29.0";
+  version = "0.30.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "tillsteinbach";
     repo = "WeConnect-python";
     rev = "v${version}";
-    sha256 = "sha256-eAOEl7KBa7wZkoJxGPtK/6W2dq1n2X+APU2mHIlz9K0=";
+    sha256 = "0miih3gq6mkmzcrqhbvpm5zq0aafvvl8f3vql5s1r8ix3hag0ljg";
   };
 
   propagatedBuildInputs = [
