From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.aiohomekit: 1.3.0 -> 1.4.0
Date: Tue, 16 Aug 2022 13:39:07 +0000
Message-ID: <186964.patch.9476aeee752f@nixpkgs.nixlore.dev>
In-Reply-To: <186964@nixpkgs.nixlore.dev>
References: <186964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186964/commits/9476aeee752f63fc16f83daec664531634de5181
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomekit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
index 024e8ef99f84..5ef03fbee755 100644
--- a/pkgs/development/python-modules/aiohomekit/default.nix
+++ b/pkgs/development/python-modules/aiohomekit/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "aiohomekit";
-  version = "1.3.0";
+  version = "1.4.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "Jc2k";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-BXAuZPMtA06uYp2q4wjB1j1AGt3RqU7UgQWrCaEO/GM=";
+    hash = "sha256-G9qoWbOsfeZ9+kUPABcAF2srIiIzGdE8ZaTOFdF1PS4=";
   };
 
   nativeBuildInputs = [
