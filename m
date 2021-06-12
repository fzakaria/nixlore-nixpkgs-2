From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.zigpy: 0.34.0 -> 0.35.1
Date: Sat, 12 Jun 2021 13:02:50 +0000
Message-ID: <126667.patch.f9eaa2e4d40f@nixpkgs.nixlore.dev>
In-Reply-To: <126667@nixpkgs.nixlore.dev>
References: <126667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126667/commits/f9eaa2e4d40f2f2a7762e88d2e8b47835434b1d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index 6484c24b1a23..ffec8bb483ab 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "zigpy";
-  version = "0.34.0";
+  version = "0.35.1";
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy";
     rev = version;
-    sha256 = "sha256-PK3Op5TO9JgORWQUE8OP4UOeMjV6gv6scRihBg8mh8U=";
+    sha256 = "sha256-W2hae1qfzLNqjYBbBjaejglBp3Kj0WtnjVxO+j/aung=";
   };
 
   propagatedBuildInputs = [
