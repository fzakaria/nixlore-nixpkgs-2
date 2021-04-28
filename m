From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyio: 2.2.0 -> 3.1.0
Date: Wed, 28 Apr 2021 02:13:37 +0000
Message-ID: <120964.patch.22e0dac41926@nixpkgs.nixlore.dev>
In-Reply-To: <120964@nixpkgs.nixlore.dev>
References: <120964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120964/commits/22e0dac419261429f174889906fb5c222cdeb9a0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index e6cc3182487a..87cf4fa78b10 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -6,8 +6,8 @@
 , idna
 , sniffio
 , typing-extensions
-, curio
 , hypothesis
+, pytest-mock
 , pytestCheckHook
 , trio
 , trustme
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "anyio";
-  version = "2.2.0";
+  version = "3.1.0";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "agronholm";
     repo = pname;
     rev = version;
-    sha256 = "0ram1niv2lg9qj53zssph104a4kxl8f94ilfn6mibn034m3ikcc8";
+    sha256 = "17zc8wxkp22xn84dqw2wbmfx8h9j3bv4why8zdn9swkv0c0r426d";
   };
 
   propagatedBuildInputs = [
@@ -35,8 +35,8 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    curio
     hypothesis
+    pytest-mock
     pytestCheckHook
     trio
     trustme
