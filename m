From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddy: 1.2.1 -> 3.0
Date: Mon, 22 Mar 2021 06:54:37 +0000
Message-ID: <117175.patch.f496f8cf6180@nixpkgs.nixlore.dev>
In-Reply-To: <117175@nixpkgs.nixlore.dev>
References: <117175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117175/commits/f496f8cf6180cad2b94acadec18f15986a53eaa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/eddy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
index 6b8f465a1061..57253ea175bd 100644
--- a/pkgs/applications/graphics/eddy/default.nix
+++ b/pkgs/applications/graphics/eddy/default.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "eddy";
-  version = "1.2.1";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "obdasystems";
     repo = pname;
     rev = "v${version}";
-    sha256 = "12j77bbva5py9bd57c80cmjvf8vll40h19n81h16lvv2r2r7jynh";
+    sha256 = "0vdlvqwdpikfb5nsmwhf42v8242qynn6qb2ykf13rfyb8ysyjnc1";
   };
 
   propagatedBuildInputs = [
