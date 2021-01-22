From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.pip: 20.3 -> 20.3.3
Date: Fri, 22 Jan 2021 16:08:59 +0000
Message-ID: <110507.patch.06857fd1de4b@nixpkgs.nixlore.dev>
In-Reply-To: <110507@nixpkgs.nixlore.dev>
References: <110507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110507/commits/06857fd1de4b865b67dc107b5f1026b6d6a10f3a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index f35ed6b3d116..9d3ed82cf33c 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pip";
-  version = "20.3";
+  version = "20.3.3";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = pname;
     rev = version;
-    sha256 = "e/2/0MrGY3myELmvuTAbNfXCBuT8kmvz9qTwITdDtQU=";
+    sha256 = "sha256-fIhPhTVSJ2SLB5W2YCpR1kTpQAeqXM67IpjUdoCGIyk=";
     name = "${pname}-${version}-source";
   };
 
