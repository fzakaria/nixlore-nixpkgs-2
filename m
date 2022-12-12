From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pynrrd: 0.4.3 -> 1.0.0
Date: Mon, 12 Dec 2022 07:43:13 +0000
Message-ID: <205731.patch.4f1e1c826d41@nixpkgs.nixlore.dev>
In-Reply-To: <205731@nixpkgs.nixlore.dev>
References: <205731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205731/commits/4f1e1c826d41fbf4b1c6ca95647e6e1a322dc034
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynrrd/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynrrd/default.nix b/pkgs/development/python-modules/pynrrd/default.nix
index a0a884297737..7d36e42da70d 100644
--- a/pkgs/development/python-modules/pynrrd/default.nix
+++ b/pkgs/development/python-modules/pynrrd/default.nix
@@ -1,8 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, numpy
 , pythonOlder
+, numpy
+, nptyping
+, typing-extensions
 }:
 
 buildPythonPackage rec {
@@ -21,6 +23,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     numpy
+    nptyping
+    typing-extensions
   ];
 
   pythonImportsCheck = [
