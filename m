From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pydsdl: 1.4.2 -> 1.10.0
Date: Tue, 19 Jan 2021 08:03:05 +0000
Message-ID: <109918.patch.130c286d9b3e@nixpkgs.nixlore.dev>
In-Reply-To: <109918@nixpkgs.nixlore.dev>
References: <109918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109918/commits/130c286d9b3e06b53b27dafc87752374f00f45bc
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydsdl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydsdl/default.nix b/pkgs/development/python-modules/pydsdl/default.nix
index 655adecd5c89..3080ece726b6 100644
--- a/pkgs/development/python-modules/pydsdl/default.nix
+++ b/pkgs/development/python-modules/pydsdl/default.nix
@@ -2,14 +2,14 @@
 
  buildPythonPackage rec {
   pname = "pydsdl";
-  version = "1.4.2";
-  disabled = pythonOlder "3.5"; # only python>=3.5 is supported
+  version = "1.10.0";
+  disabled = pythonOlder "3.6"; # only python>=3.6 is supported
 
   src = fetchFromGitHub {
     owner = "UAVCAN";
     repo = pname;
     rev = version;
-    sha256 = "03kbpzdrjzj5vpgz5rhc110pm1axdn3ynv88b42zq6iyab4k8k1x";
+    sha256 = "0ikwswd6q4nkfr7wnjf4llwh9alydj57ny5yys0yakaq457sy6q4";
   };
 
   propagatedBuildInputs = [
