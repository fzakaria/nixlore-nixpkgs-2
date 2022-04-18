From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.asana: 0.10.9 -> 0.10.13
Date: Mon, 18 Apr 2022 05:08:11 +0000
Message-ID: <169163.patch.8358498fe5a8@nixpkgs.nixlore.dev>
In-Reply-To: <169163@nixpkgs.nixlore.dev>
References: <169163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169163/commits/8358498fe5a8136d428dd80fd746f26b238e7f14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asana/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asana/default.nix b/pkgs/development/python-modules/asana/default.nix
index d179f3f94902..1126216fc363 100644
--- a/pkgs/development/python-modules/asana/default.nix
+++ b/pkgs/development/python-modules/asana/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "asana";
-  version = "0.10.9";
+  version = "0.10.13";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "asana";
     repo = "python-asana";
-    rev = "v${version}";
-    sha256 = "sha256-9gOkCMY15ChdhiFdzS0TjvWpVTKKEGt7XIcK6EhkSK8=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-hHY4GkjIXjvsZz68Ds5JHkalQPIL7/Oh4HX4A6azASI=";
   };
 
   propagatedBuildInputs = [
