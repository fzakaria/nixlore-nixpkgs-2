From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.edk2-pytool-library: 0.14.1 -> 0.15.0
Date: Fri, 19 May 2023 04:04:50 +0000
Message-ID: <232750.patch.4f7eab5c8211@nixpkgs.nixlore.dev>
In-Reply-To: <232750@nixpkgs.nixlore.dev>
References: <232750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232750/commits/4f7eab5c821195b0f81b03a1e5a863c463b8ada3
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tianocore/edk2-pytool-library/compare/v0.14.1...v0.15.0
---
 .../python-modules/edk2-pytool-library/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edk2-pytool-library/default.nix b/pkgs/development/python-modules/edk2-pytool-library/default.nix
index 75bfc7eb5afb..f30802655ca8 100644
--- a/pkgs/development/python-modules/edk2-pytool-library/default.nix
+++ b/pkgs/development/python-modules/edk2-pytool-library/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "edk2-pytool-library";
-  version = "0.14.1";
+  version = "0.15.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "tianocore";
     repo = "edk2-pytool-library";
     rev = "v${version}";
-    hash = "sha256-l3ZM2xxZrFz7n/uLSd994l+mGJDi4Qw4C2Lg2uyttL8=";
+    hash = "sha256-YNXaptzsIlMXaZu8mFihsaQfmPALUcL47BFn4m8GMfY=";
   };
 
   nativeBuildInputs = [
