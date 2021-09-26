From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twilio: 6.56.0 -> 7.0.0
Date: Sun, 26 Sep 2021 09:20:03 +0000
Message-ID: <139521.patch.377cc0258b9f@nixpkgs.nixlore.dev>
In-Reply-To: <139521@nixpkgs.nixlore.dev>
References: <139521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139521/commits/377cc0258b9f51c9b03a27e7d30b4265178e442b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twilio/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
index 367117e17e83..aa2eeb0d7bb2 100644
--- a/pkgs/development/python-modules/twilio/default.nix
+++ b/pkgs/development/python-modules/twilio/default.nix
@@ -7,19 +7,18 @@
 , pysocks
 , pytz
 , requests
-, six
 }:
 
 buildPythonPackage rec {
   pname = "twilio";
-  version = "6.56.0";
+  version = "7.0.0";
 
 
   src = fetchFromGitHub {
     owner = "twilio";
     repo = "twilio-python";
     rev = version;
-    sha256 = "sha256-vVJuuPxVyOqnplPYrjCjIm5IyIFZvsCMoDLrrHpHK+4=";
+    sha256 = "sha256-jowfUt0TWVmQzWbw6nkEiiAvExn7dkuXYJrZWAx9KRA=";
   };
 
   propagatedBuildInputs = [
@@ -27,7 +26,6 @@ buildPythonPackage rec {
     pysocks
     pytz
     requests
-    six
   ];
 
   checkInputs = [
