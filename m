From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.hahomematic: 2022.10.6 -> 2022.10.7
Date: Sat, 22 Oct 2022 07:44:39 +0000
Message-ID: <197176.patch.010f41331142@nixpkgs.nixlore.dev>
In-Reply-To: <197176@nixpkgs.nixlore.dev>
References: <197176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197176/commits/010f41331142b2b24b98c3981f9b61e3b73e9059
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 618bc5b6cc2c..d31600f26fcc 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2022.10.6";
+  version = "2022.10.7";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-rZb1VlJvzRt3YxEK5jrzqYTZXEPbiPJek8XtkUhzgm8=";
+    sha256 = "sha256-9jrrtroTy9WnLHF/l3EEd2LDJOcWYfrdNxT4pJhYd2Y=";
   };
 
   nativeBuildInputs = [
