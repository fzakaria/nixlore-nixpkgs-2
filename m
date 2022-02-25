From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] misskey: 12.107.0 -> 12.108.1
Date: Fri, 25 Feb 2022 15:58:08 +0000
Message-ID: <161855.patch.adcdf5efbf0f@nixpkgs.nixlore.dev>
In-Reply-To: <161855@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855/commits/adcdf5efbf0f8a854d765dc0894682bb33019817
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misskey/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/misskey/default.nix b/pkgs/servers/misskey/default.nix
index 3d6a89d7007a..906cb13cf43f 100644
--- a/pkgs/servers/misskey/default.nix
+++ b/pkgs/servers/misskey/default.nix
@@ -12,26 +12,26 @@
 }:
 
 let
-  version = "12.107.0";
+  version = "12.108.1";
 
   src = fetchFromGitHub {
     owner = "misskey-dev";
     repo = "misskey";
     rev = version;
-    sha256 = "sha256-ovoqqFnWZe99yeYWKfiGR0BgyvOnWyb2wa026qKL8Io=";
+    sha256 = "sha256-NTspyTNy3cqc43+YLeCKRR46D7BvtIWoNCmwgqykHgs=";
   };
 
   deps = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    sha256 = "sha256-c8R5w0DffBtEkaePyPjJsb3OsNaN9lCDzf4QWSTfMPk=";
+    sha256 = "sha256-1NEeuBVp5e7RtFzYeT4nTGxGs2oeTxqiz20pEZXmcbo=";
   };
   backendDeps = fetchYarnDeps {
     yarnLock = "${src}/packages/backend/yarn.lock";
-    sha256 = "sha256-AJ9RB0fJTHELPoqshM9Tvaq/fXpwiiU55n4zvSvZRN4=";
+    sha256 = "sha256-G01hkYthBCZnsvPNaTIXSgTN9/1inJXhh34umxfxUsc=";
   };
   clientDeps = fetchYarnDeps {
     yarnLock = "${src}/packages/client/yarn.lock";
-    sha256 = "sha256-Jk3XCsrSUyRAaUC6tJBqBslmU2J26bJyw64TAovCLH8=";
+    sha256 = "sha256-LwGjqHN59KditL3igVP1/TZ7cZSbrZopOl9A0c1nlW8=";
   };
 
 in stdenv.mkDerivation {
