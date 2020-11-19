From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy-zigate: 0.6.2 -> 0.7.2
Date: Thu, 19 Nov 2020 14:17:21 +0000
Message-ID: <104280.patch.a296b76d025f@nixpkgs.nixlore.dev>
In-Reply-To: <104280@nixpkgs.nixlore.dev>
References: <104280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104280/commits/a296b76d025fcd23eb4a133f439b4440f1234888
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The src hash update was missing in d480d9336d56385a3c6cd5cda74c4473469b3dd3.
---
 pkgs/development/python-modules/zigpy-zigate/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zigpy-zigate/default.nix b/pkgs/development/python-modules/zigpy-zigate/default.nix
index b1f881fd2aa3..e07451c26334 100644
--- a/pkgs/development/python-modules/zigpy-zigate/default.nix
+++ b/pkgs/development/python-modules/zigpy-zigate/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , pyserial
 , pyserial-asyncio
+, pyusb
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -21,12 +22,13 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zigpy-zigate";
     rev = "v${version}";
-    sha256 = "EV6DV+BytUcPMtzYVKDnq/Uv2efg3stjL5uVlL62II4=";
+    sha256 = "0ycrsmp3n3awiyj0gbq6xnaa2s9mpc5l7mlmfc00rfnx7rr2z4ha";
   };
 
   buildInputs = [
     pyserial
     pyserial-asyncio
+    pyusb
     zigpy
   ];
 
